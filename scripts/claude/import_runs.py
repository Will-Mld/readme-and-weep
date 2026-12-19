#!/usr/bin/env python3
"""Convert the raw Claude Code runs into this repo's runs/ layout, so build_report.py can use the
same analysis code as scripts/build_report.py.

Usage: python3 scripts/claude/import_runs.py RAW_DIR CHECKER_DIR [--out runs/claude1]
  RAW_DIR      runs/<batch>/<condition>/<task>/s<k>/{stream.jsonl,final.json}, runs/<batch>/results.jsonl (run_claude.py)
  CHECKER_DIR  the same tree as written by labsrv.py on the machine that compiled the programs
               (r<round>/ and calls/c<n>/ with prog.alg, translate.log, cc.log, run.out)
Nothing is edited: programs, logs, replies and reasoning summaries are copied as they are.
"""
import argparse
import json
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BATCHES = ("pilot", "velm", "hard", "sonnet", "hard-sonnet", "haiku", "hard-haiku")
REMIND = "You have not run your program yet. Test it with compile_and_run first, then reply with your final program."
NUDGE = "Reply with your final program: the whole program in a single fenced code block."
REJECTED = "The translator rejected the program:\n"


def text_of(c):
    return c if isinstance(c, str) else "".join(x.get("text", "") for x in c or [])


def copy_step(src, dst, log=""):
    dst.mkdir(parents=True, exist_ok=True)
    for f in ("prog.alg", "prog_velm.txt", "prog_tarn.txt", "translate.log", "cc.log", "run.out", "leaks.json", "reply.md"):
        if (src / f).exists():
            shutil.copyfile(src / f, dst / f)
    if log and not (dst / "prog.alg").exists():       # rejected by the Velm/Tarn translator, before MARST
        (dst / "translator.log").write_text(log, encoding="utf-8")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("raw"), ap.add_argument("checker"), ap.add_argument("--out", default=str(ROOT / "runs" / "claude1"))
    a = ap.parse_args()
    out = Path(a.out)
    shutil.rmtree(out, ignore_errors=True)
    out.mkdir(parents=True)
    records = []
    for batch in BATCHES:
        for line in (Path(a.raw) / batch / "results.jsonl").read_text().splitlines():
            r = json.loads(line)
            if r["stage"] == "runner_error":
                continue
            rel = Path(r["cond"]) / r["task"] / f"s{r['sample']}"
            raw, chk = Path(a.raw) / batch / rel, Path(a.checker) / batch / rel
            model, agent = r["models"][0], r["cond"][0] in "EF"
            d = out / model / rel
            d.mkdir(parents=True)
            ev = json.loads((raw / "final.json").read_text())["eval"]
            calls = [json.loads(x) for x in (chk / "calls" / "calls.jsonl").read_text().splitlines()] \
                if (chk / "calls" / "calls.jsonl").exists() else []
            first = max([i for i, c in enumerate(calls) if c["n"] == 1], default=0)
            calls = calls[first:]                      # hard/F_velm/H2/s1 was interrupted and started again: see method.md

            # the conversation, in the order in which the model saw it
            msgs, thoughts, stages, inputs, used = [], [[]], [], {}, set()
            turn_ended, ncalls, reminded, limit = False, 0, False, False
            tool_started = False
            for x in (raw / "stream.jsonl").read_text(encoding="utf-8").splitlines():
                limit |= "Output token limit hit" in x
                x = json.loads(x)
                tool_started |= x.get("subtype") == "init" and bool(x.get("tools"))
                if x["type"] == "result":
                    turn_ended = True
                    continue
                content = (x.get("message") or {}).get("content")
                if x["type"] not in ("assistant", "user") or not isinstance(content, list):
                    continue
                if turn_ended:                         # a further turn: the harness sent a message
                    turn_ended = False
                    thoughts.append([])
                    if agent:
                        first = ncalls == 0 and not reminded and r["reminded"]
                        reminded |= first
                        msgs.append({"role": "user", "content": REMIND if first else NUDGE})
                for b in content:
                    if b["type"] == "thinking" and b.get("thinking"):
                        thoughts[-1].append(b["thinking"])
                    elif b["type"] == "text" and x["type"] == "assistant":
                        msgs.append({"role": "assistant", "content": b["text"]})
                    elif b["type"] == "tool_use":
                        ncalls += 1
                        inputs[b["id"]] = b["input"].get("program", "")
                        thoughts[-1].append(None)      # marks the place of a tool call
                    elif b["type"] == "tool_result":
                        t, prog = text_of(b["content"]), inputs.get(b["tool_use_id"], "")
                        hit = next((c for c in calls if c["n"] not in used and c["program"] == prog and t.startswith(c["text"])), None)
                        m = {"role": "tool", "content": t}
                        if hit:
                            used.add(hit["n"])
                            stages.append(hit["stage"])
                            m["call"] = len(stages)
                            copy_step(chk / "calls" / f"c{hit['n']:02d}", d / "calls" / f"c{len(stages):02d}",
                                      hit["text"].removeprefix(REJECTED))
                        msgs.append(m)
            assert len(used) == len(calls), (batch, rel, len(used), len(calls))
            (d / "transcript.json").write_text(json.dumps({"messages": msgs, "thinking": thoughts}, ensure_ascii=False))
            last = len(r["stages"]) - 1 if not agent else 0
            for rnd in range(last + 1):
                copy_step(chk / f"r{rnd}", d / f"r{rnd}", ev.get("log") or "" if rnd == last else "")
                final = rnd == last
                records.append({"model": model, "cond": r["cond"], "task": r["task"], "sample": r["sample"], "round": rnd,
                                "stage": r["stage"] if final else r["stages"][rnd], "final": final, "batch": batch,
                                **({"matched": r["matched"], "wall_s": r["wall_s"], "output_tokens": r["outputTokens"],
                                    "cost_usd": r["costUSD"], "hit_output_limit": limit,
                                    "tool_calls": len(calls) if agent else None, "refused_calls": r["tool_calls"] - len(calls) if agent else None,
                                    "call_stages": stages, "tool_started": tool_started if agent else None} if final else {})})
    shutil.copytree(Path(a.raw).resolve().parent / "prompts", out / "prompts", ignore=shutil.ignore_patterns("X0.txt"), dirs_exist_ok=True)
    (out / "results.jsonl").write_text("".join(json.dumps(x) + "\n" for x in records))
    print(sum(x["final"] for x in records), "attempts,", len(records), "answers")


if __name__ == "__main__":
    main()
