#!/usr/bin/env python3
"""Spec-only language experiment: test runner.

For every (model x condition x task x sample) it:
  1. builds the prompt (implementation notes, optionally the ALGOL 60 Revised Report, the task),
  2. asks a local Ollama model,
  3. extracts the program, translates it with GNU MARST, compiles the C with gcc, runs it,
  4. compares the numbers the program prints with the task's expected numbers.
Condition D adds up to N repair rounds in which the model sees the compiler/runtime errors.

Everything is saved under runs/<run-id>/...; results are appended to runs/<run-id>/results.jsonl.
The run is resumable: items already in results.jsonl are skipped.
"""
import argparse
import json
import re
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent          # ~/projects/testai
MARST = ROOT / "tools" / "marst"
SPEC = ROOT / "spec"
TASKS = ROOT / "tasks"
OLLAMA_CHAT = "http://localhost:11434/api/chat"

# condition -> (report file or None, repair rounds)
CONDITIONS = {
    "A_notes":     (None, 0),
    "B_spec_noex": ("rr_noexamples.txt", 0),
    "C_spec_full": ("rr_full.txt", 0),
    "D_feedback":  ("rr_full.txt", 3),
}

REPORT_INTRO = (
    "Below is the defining document of the programming language ALGOL 60, the "
    "\"Revised Report on the Algorithmic Language ALGOL 60\". Treat it as the authoritative "
    "definition of the language."
)
NOTES_INTRO = (
    "Below are the notes for the ALGOL 60 implementation that will compile your program "
    "(how the symbols are typed, and the available input/output procedures)."
)
OUTPUT_RULES = (
    "Write a complete ALGOL 60 program that solves the task and can be compiled by the "
    "implementation described above. Reply with the whole program in a single fenced code "
    "block that starts with ```algol and ends with ```."
)


# ----------------------------------------------------------------------------- prompts
def build_prompt(cond, task):
    report_file, _ = CONDITIONS[cond]
    parts = []
    if report_file:
        report = (SPEC / report_file).read_text(encoding="utf-8")
        parts.append(f"{REPORT_INTRO}\n\n<report>\n{report}\n</report>")
    notes = (SPEC / "impl_notes.md").read_text(encoding="utf-8")
    parts.append(f"{NOTES_INTRO}\n\n<implementation-notes>\n{notes}\n</implementation-notes>")
    parts.append(f"Task:\n{task['prompt'].strip()}")
    parts.append(OUTPUT_RULES)
    return "\n\n".join(parts)


def feedback_message(ev):
    stage = ev["stage"]
    log = ev.get("log", "").strip()[-3000:]
    if stage == "no_code":
        return "I could not find a program in your reply. " + OUTPUT_RULES
    if stage in ("translate", "cc"):
        return ("The program did not compile. Compiler messages:\n```\n" + log + "\n```\n"
                "Fix the program. " + OUTPUT_RULES)
    if stage == "run_timeout":
        return "The program compiled but did not finish within the time limit. Fix it. " + OUTPUT_RULES
    if stage == "run_error":
        return ("The program compiled but failed while running. Output and error messages:\n```\n"
                + log + "\n```\nFix the program. " + OUTPUT_RULES)
    # wrong output: show what it printed, not the expected values
    return ("The program compiled and ran, but its output is not correct. It printed:\n```\n"
            + ev.get("stdout", "")[-2000:] + "\n```\nFind and fix the error. " + OUTPUT_RULES)


# ----------------------------------------------------------------------------- ollama
def chat(model, messages, num_ctx, num_predict, seed, think):
    payload = {
        "model": model,
        "messages": messages,
        "stream": False,
        "keep_alive": "30m",
        "options": {"num_ctx": num_ctx, "num_predict": num_predict, "seed": seed},
    }
    if think is not None:
        payload["think"] = think
    req = urllib.request.Request(OLLAMA_CHAT, data=json.dumps(payload).encode(),
                                 headers={"Content-Type": "application/json"})
    t0 = time.time()
    with urllib.request.urlopen(req, timeout=7200) as f:
        data = json.load(f)
    data["_wall_s"] = round(time.time() - t0, 1)
    return data


def chat_retry(*args, tries=4, chat_fn=None):
    """chat() with retries: if Ollama is restarting or briefly down, wait 1, 2, 3 minutes before giving up."""
    chat_fn = chat_fn or chat
    for i in range(tries):
        try:
            return chat_fn(*args)
        except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
            if i == tries - 1:
                raise
            print(f"   ollama error {e!r}; retry {i + 1}/{tries - 1} in {60 * (i + 1)} s", flush=True)
            time.sleep(60 * (i + 1))


# ----------------------------------------------------------------------------- code + checking
FENCE = re.compile(r"```[ \t]*([A-Za-z0-9_+-]*)[ \t]*\n(.*?)```", re.S)


def extract_code(text):
    text = re.sub(r"<think>.*?</think>", "", text, flags=re.S)
    blocks = [b for _, b in FENCE.findall(text)]
    blocks = [b for b in blocks if re.search(r"\bbegin\b", b)]
    if blocks:
        return max(blocks, key=len).strip() + "\n"
    m = re.search(r"\bbegin\b.*\bend\b", text, re.S)      # unfenced fallback
    return (m.group(0) + "\n") if m else None


NUM = re.compile(r"[-+]?(?:\d+\.\d*|\.\d+|\d+)(?:[eE#][-+]?\d+)?")


def numbers_in(text):
    out = []
    for tok in NUM.findall(text):
        try:
            out.append(float(tok.replace("#", "e")))
        except ValueError:
            pass
    return out


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(a - b) <= max(abs_, rel * max(abs(a), abs(b)))


def run(cmd, cwd, timeout, stdin=""):
    try:
        r = subprocess.run(cmd, cwd=cwd, input=stdin, capture_output=True, text=True,
                           timeout=timeout, errors="replace")
        return r.returncode, r.stdout, r.stderr, False
    except subprocess.TimeoutExpired as e:
        out = e.stdout.decode(errors="replace") if isinstance(e.stdout, bytes) else (e.stdout or "")
        return None, out, "", True


def evaluate(code, workdir, task):
    workdir.mkdir(parents=True, exist_ok=True)
    if code is None:
        return {"stage": "no_code", "ok": False}
    (workdir / "prog.alg").write_text(code, encoding="utf-8")
    rc, out, err, _ = run([str(MARST / "bin" / "marst"), "prog.alg", "-o", "prog.c"], workdir, 60)
    (workdir / "translate.log").write_text(out + err, encoding="utf-8")
    if rc != 0:
        return {"stage": "translate", "ok": False, "log": (out + err)}
    rc, out, err, _ = run(["gcc", "-O1", "-w", "prog.c", "-I", str(MARST / "include"),
                           "-L", str(MARST / "lib"), f"-Wl,-rpath,{MARST / 'lib'}",
                           "-lalgol", "-lm", "-o", "prog"], workdir, 120)
    (workdir / "cc.log").write_text(out + err, encoding="utf-8")
    if rc != 0:
        return {"stage": "cc", "ok": False, "log": (out + err)}
    rc, out, err, timed_out = run(["./prog"], workdir, task.get("time_limit", 20),
                                  stdin=task.get("stdin", ""))
    (workdir / "run.out").write_text(out + ("\n--- stderr ---\n" + err if err else ""), encoding="utf-8")
    if timed_out:
        return {"stage": "run_timeout", "ok": False, "stdout": out[-4000:]}
    if rc != 0:
        return {"stage": "run_error", "ok": False, "stdout": out[-4000:], "log": out[-2000:] + err}
    got, exp = numbers_in(out), task["expected"]
    matched = sum(1 for g, e in zip(got, exp) if close(g, e))
    ok = len(got) == len(exp) and matched == len(exp)
    return {"stage": "ok" if ok else "wrong_output", "ok": ok, "stdout": out[-4000:],
            "matched": matched, "expected_n": len(exp), "got_n": len(got)}


# ----------------------------------------------------------------------------- main loop
def safe(name):
    return re.sub(r"[^A-Za-z0-9._-]", "_", name)


def load_done(results):
    done = set()
    if results.exists():
        for line in results.read_text(encoding="utf-8").splitlines():
            r = json.loads(line)
            if r.get("final") and r.get("stage") != "ollama_error":     # errored items are re-run on resume
                done.add((r["model"], r["cond"], r["task"], r["sample"]))
    return done


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--run-id", required=True)
    ap.add_argument("--models", required=True, help="comma-separated Ollama model names")
    ap.add_argument("--conds", default=",".join(CONDITIONS))
    ap.add_argument("--tasks", default="", help="comma-separated task ids (default: all)")
    ap.add_argument("--samples", type=int, default=3)
    ap.add_argument("--num-predict", type=int, default=16384)
    ap.add_argument("--ctx-notes", type=int, default=32768, help="num_ctx for condition A")
    ap.add_argument("--ctx-spec", type=int, default=65536, help="num_ctx for conditions with the report")
    ap.add_argument("--think", default="true", help="true|false|low|medium|high|none(omit)")
    args = ap.parse_args()

    think = {"true": True, "false": False, "none": None}.get(args.think, args.think)
    rundir = ROOT / "runs" / args.run_id
    rundir.mkdir(parents=True, exist_ok=True)
    results = rundir / "results.jsonl"
    done = load_done(results)
    with (rundir / "config.jsonl").open("a", encoding="utf-8") as f:     # one line per invocation
        f.write(json.dumps({"started": time.strftime("%Y-%m-%d %H:%M:%S"), **vars(args)}) + "\n")

    task_files = sorted(TASKS.glob("T*.json"))
    tasks = [json.loads(p.read_text(encoding="utf-8")) for p in task_files]
    if args.tasks:
        wanted = args.tasks.split(",")
        tasks = [t for t in tasks if t["id"] in wanted]

    for model in args.models.split(","):
        for cond in args.conds.split(","):
            report_file, rounds = CONDITIONS[cond]
            num_ctx = args.ctx_spec if report_file else args.ctx_notes
            for task in tasks:
                prompt = build_prompt(cond, task)
                for s in range(1, args.samples + 1):
                    key = (model, cond, task["id"], s)
                    if key in done:
                        continue
                    base = rundir / safe(model) / cond / task["id"] / f"s{s}"
                    base.mkdir(parents=True, exist_ok=True)
                    (base / "prompt.txt").write_text(prompt, encoding="utf-8")
                    messages = [{"role": "user", "content": prompt}]
                    seed = 1000 * s + 17
                    for rnd in range(rounds + 1):
                        rdir = base / f"r{rnd}"
                        rdir.mkdir(parents=True, exist_ok=True)
                        try:
                            data = chat_retry(model, messages, num_ctx, args.num_predict, seed, think)
                        except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
                            rec = {"model": model, "cond": cond, "task": task["id"], "sample": s,
                                   "round": rnd, "stage": "ollama_error", "ok": False,
                                   "error": repr(e), "final": True}
                            with results.open("a", encoding="utf-8") as f:
                                f.write(json.dumps(rec) + "\n")
                            print(f"[{model} {cond} {task['id']} s{s} r{rnd}] OLLAMA ERROR {e!r}", flush=True)
                            break
                        msg = data.get("message", {})
                        content, thinking = msg.get("content", ""), msg.get("thinking", "")
                        (rdir / "response.json").write_text(json.dumps(data, indent=1), encoding="utf-8")
                        (rdir / "reply.md").write_text(content, encoding="utf-8")
                        if thinking:
                            (rdir / "thinking.md").write_text(thinking, encoding="utf-8")
                        code = extract_code(content)
                        ev = evaluate(code, rdir, task)
                        final = ev["ok"] or rnd == rounds
                        rec = {"model": model, "cond": cond, "task": task["id"], "sample": s,
                               "round": rnd, "final": final, **{k: v for k, v in ev.items() if k != "stdout"},
                               "prompt_tokens": data.get("prompt_eval_count"),
                               "output_tokens": data.get("eval_count"),
                               "thinking_chars": len(thinking), "done_reason": data.get("done_reason"),
                               "wall_s": data.get("_wall_s"), "num_ctx": num_ctx}
                        rec.pop("log", None)
                        with results.open("a", encoding="utf-8") as f:
                            f.write(json.dumps(rec) + "\n")
                        print(f"[{model} {cond} {task['id']} s{s} r{rnd}] {ev['stage']:<12} "
                              f"in={rec['prompt_tokens']} out={rec['output_tokens']} "
                              f"{rec['wall_s']}s {rec['done_reason']}", flush=True)
                        if final:
                            break
                        messages += [{"role": "assistant", "content": content},
                                     {"role": "user", "content": feedback_message(ev)}]
    print("RUN_COMPLETE", flush=True)


if __name__ == "__main__":
    sys.exit(main())
