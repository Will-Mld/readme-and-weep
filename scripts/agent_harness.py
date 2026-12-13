#!/usr/bin/env python3
"""Agent mode (conditions E and F): the model gets a compile_and_run tool and decides itself how to use it.

  E_agent_notes: implementation notes + task + tool              (learn from the compiler alone)
  F_agent_spec:  full Revised Report + notes + task + tool        (manual + compiler)

The model may call the tool up to --max-calls times, also to try out small test programs. The tool returns
the MARST / gcc messages or what the program printed, never the expected values. When the model replies
without a tool call, its program is final and is checked exactly as in harness.py.

Separate from harness.py (which it imports for shared helpers only). Results: runs/<run-id>/results.jsonl;
per sample: transcript.json, turns/tNN.json, calls/cNN/ (every program the model tried), r0/ (final program).
Resumable: samples already in results.jsonl are skipped.
"""
import argparse
import json
import re
import resource
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import harness as H  # noqa: E402

CONDITIONS = {"E_agent_notes": None, "F_agent_spec": "rr_full.txt"}

TOOL = {"type": "function", "function": {
    "name": "compile_and_run",
    "description": ("Translate a complete ALGOL 60 program with GNU MARST, compile it and run it. Returns the "
                    "translator or compiler messages if it does not compile; otherwise what the program wrote "
                    "to standard output and standard error."),
    "parameters": {"type": "object",
                   "properties": {"program": {"type": "string",
                                              "description": "The complete ALGOL 60 program text."}},
                   "required": ["program"]}}}

AGENT_RULES = (
    "Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation "
    "described above.\n\n"
    "You have a tool, compile_and_run, that translates, compiles and runs an ALGOL 60 program on this "
    "implementation and shows you the result. You can call it up to {max_calls} times, and you must test your "
    "program with it at least once before you give your final answer. You may also use it "
    "to try out small test programs, to find out how the language or this implementation behaves. The tool "
    "shows what your program prints; it does not tell you whether the output is correct.\n\n"
    "When you are done, reply without calling the tool, with your final program: the whole program in a "
    "single fenced code block that starts with ```algol and ends with ```."
)

INLINE = re.compile(r"\binline\s*\(")      # MARST extension that embeds raw C: not allowed


UNTESTED_REMINDER = ("You have not run your program yet. Test it with compile_and_run first, then reply with "
                     "your final program.")
FENCE_OPEN = re.compile(r"^\s*(`{3,}\s*[\w+-]*|algol(\s*60)?)\s*$", re.I)   # ```algol, ```, or a bare label
FENCE_CLOSE = re.compile(r"^\s*`{3,}\s*$")


def no_strings(code):
    return re.sub(r'"(\\.|[^"\\])*"', '""', code)


def clean_program(prog):
    """Drop a Markdown fence or a bare 'algol' label around a program sent to the tool. That is a formatting
    slip (the final answer is asked for in an ```algol block), not something the model got wrong about the
    language, so it should not cost tool calls."""
    lines = prog.strip("\n").split("\n")
    while lines and (not lines[0].strip() or FENCE_OPEN.match(lines[0])):
        lines.pop(0)
    while lines and (not lines[-1].strip() or FENCE_CLOSE.match(lines[-1])):
        lines.pop()
    return "\n".join(lines) + "\n"


def extract_final(text):
    """The model's final program: as harness.extract_code, but also accept a fenced block without 'begin'
    (a wrong program is still a program: it should fail in MARST, not count as 'no answer')."""
    code = H.extract_code(text)
    if code:
        return code
    text = re.sub(r"<think>.*?</think>", "", text, flags=re.S)
    blocks = H.FENCE.findall(text)
    labelled = [b for lang, b in blocks if lang.lower().startswith("algol")]
    pick = labelled or [b for _, b in blocks]
    return (pick[-1].strip() + "\n") if pick else None


def build_prompt(cond, task, max_calls):
    parts = []
    if CONDITIONS[cond]:
        report = (H.SPEC / CONDITIONS[cond]).read_text(encoding="utf-8")
        parts.append(f"{H.REPORT_INTRO}\n\n<report>\n{report}\n</report>")
    notes = (H.SPEC / "impl_notes.md").read_text(encoding="utf-8")
    parts.append(f"{H.NOTES_INTRO}\n\n<implementation-notes>\n{notes}\n</implementation-notes>")
    parts.append(f"Task:\n{task['prompt'].strip()}")
    parts.append(AGENT_RULES.format(max_calls=max_calls))
    return "\n\n".join(parts)


# ----------------------------------------------------------------------------- the tool
def _limits(cpu_s):
    def f():
        resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))       # 2 GiB memory
        resource.setrlimit(resource.RLIMIT_FSIZE, (50 << 20, 50 << 20))  # 50 MiB per written file
        resource.setrlimit(resource.RLIMIT_CPU, (cpu_s, cpu_s + 5))
    return f


def head(text, max_lines=60, max_chars=4000):
    lines = text.splitlines()
    out = "\n".join(lines[:max_lines])[:max_chars]
    return out + ("\n[... truncated]" if len(lines) > max_lines or len(out) >= max_chars else "")


def compile_and_run(code, d, time_limit):
    """Returns (stage, text for the model). Writes prog.alg and logs into d."""
    d.mkdir(parents=True, exist_ok=True)
    code = code if code.endswith("\n") else code + "\n"
    (d / "prog.alg").write_text(code, encoding="utf-8")
    if INLINE.search(no_strings(code)):
        return "forbidden", "error: the inline pseudo procedure is not available in this environment."
    rc, out, err, _ = H.run([str(H.MARST / "bin" / "marst"), "prog.alg", "-o", "prog.c"], d, 60)
    (d / "translate.log").write_text(out + err, encoding="utf-8")
    if rc != 0:
        return "translate", "MARST rejected the program:\n" + head(out + err)
    rc, out, err, _ = H.run(["gcc", "-O1", "-w", "prog.c", "-I", str(H.MARST / "include"),
                             "-L", str(H.MARST / "lib"), f"-Wl,-rpath,{H.MARST / 'lib'}",
                             "-lalgol", "-lm", "-o", "prog"], d, 120)
    (d / "cc.log").write_text(out + err, encoding="utf-8")
    if rc != 0:
        return "cc", "MARST translated the program, but the C compiler rejected the result:\n" + head(out + err)
    try:
        r = subprocess.run(["./prog"], cwd=d, input="", capture_output=True, text=True, errors="replace",
                           timeout=time_limit, preexec_fn=_limits(time_limit))
        out, err, rc, timed_out = r.stdout, r.stderr, r.returncode, False
    except subprocess.TimeoutExpired as e:
        out = e.stdout.decode(errors="replace") if isinstance(e.stdout, bytes) else (e.stdout or "")
        err, rc, timed_out = "", None, True
    if rc in (-24, -9):                       # SIGXCPU / SIGKILL from the CPU-time limit: also a timeout
        timed_out = True
    (d / "run.out").write_text(out + ("\n--- stderr ---\n" + err if err else ""), encoding="utf-8")
    if timed_out:
        return "run_timeout", (f"The program compiled but was stopped after {time_limit} seconds. "
                               "Standard output so far:\n" + head(out, 40, 2000))
    if rc != 0:
        return "run_error", (f"The program compiled but stopped with an error (exit code {rc}).\n"
                             "Standard output:\n" + head(out, 40, 2000) + "\nStandard error:\n" + head(err, 20, 1500))
    text = "The program compiled and ran.\nStandard output:\n" + head(out, 80, 3000)
    if err.strip():
        text += "\nStandard error:\n" + head(err, 20, 1500)
    return "ran", text


# ----------------------------------------------------------------------------- ollama
def chat(model, messages, num_ctx, num_predict, seed, think, tools):
    payload = {"model": model, "messages": messages, "stream": False, "keep_alive": "30m",
               "options": {"num_ctx": num_ctx, "num_predict": num_predict, "seed": seed}}
    if think is not None:
        payload["think"] = think
    if tools:
        payload["tools"] = tools
    req = urllib.request.Request(H.OLLAMA_CHAT, data=json.dumps(payload).encode(),
                                 headers={"Content-Type": "application/json"})
    t0 = time.time()
    with urllib.request.urlopen(req, timeout=7200) as f:
        data = json.load(f)
    data["_wall_s"] = round(time.time() - t0, 1)
    return data


def call_args(tc):
    fn = tc.get("function", {})
    args = fn.get("arguments", {})
    if isinstance(args, str):
        try:
            args = json.loads(args)
        except json.JSONDecodeError:
            args = {}
    return fn.get("name"), args if isinstance(args, dict) else {}


# ----------------------------------------------------------------------------- one agent session
def run_sample(model, cond, task, s, sdir, a, think, log):
    prompt = build_prompt(cond, task, a.max_calls)
    sdir.mkdir(parents=True, exist_ok=True)
    (sdir / "prompt.txt").write_text(prompt, encoding="utf-8")
    num_ctx = a.ctx_spec if CONDITIONS[cond] else a.ctx_notes
    messages = [{"role": "user", "content": prompt}]
    seed = 1000 * s + 17
    calls = turns = nudges = out_tokens = cleaned_calls = 0
    call_stages, last_prog, code, end_reason, force_final, reminded = [], None, None, None, False, False
    t0 = time.time()
    while True:
        turns += 1
        tools = None if force_final or calls >= a.max_calls else [TOOL]
        try:
            data = H.chat_retry(model, messages, num_ctx, a.num_predict, seed, think, tools, chat_fn=chat)
        except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
            end_reason = f"ollama_error: {e!r}"
            break
        (sdir / "turns").mkdir(exist_ok=True)
        (sdir / "turns" / f"t{turns:02d}.json").write_text(json.dumps(data, indent=1), encoding="utf-8")
        msg = data.get("message", {})
        out_tokens += data.get("eval_count") or 0
        tcs = msg.get("tool_calls") or []
        for m in messages:                       # keep the reasoning of the latest turn only
            if m["role"] == "assistant":
                m.pop("thinking", None)
        am = {"role": "assistant", "content": msg.get("content", "")}
        if tcs:
            am["tool_calls"] = tcs
        if msg.get("thinking"):
            am["thinking"] = msg["thinking"]
        messages.append(am)

        if tcs:
            for tc in tcs:
                name, args = call_args(tc)
                prog = args.get("program")
                if calls >= a.max_calls:
                    text = "Tool call limit reached. Reply now with your final program, without calling the tool."
                elif name != "compile_and_run" or not isinstance(prog, str) or not prog.strip():
                    text = "error: call compile_and_run with one argument, program: the complete program text."
                else:
                    calls += 1
                    cdir = sdir / "calls" / f"c{calls:02d}"
                    raw, prog = prog, clean_program(prog)
                    last_prog = prog
                    stage, text = compile_and_run(prog, cdir, task.get("time_limit", 20))
                    if raw.strip() != prog.strip():
                        cleaned_calls += 1
                        (cdir / "prog_raw.alg").write_text(raw, encoding="utf-8")
                    call_stages.append(stage)
                    log(f"[{model} {cond} {task['id']} s{s} t{turns}] call {calls}: {stage:<11} "
                        f"out={data.get('eval_count')} {data.get('_wall_s')}s")
                messages.append({"role": "tool", "tool_name": "compile_and_run", "content": text})
            if calls >= a.max_calls and not force_final:
                force_final = True
                messages.append({"role": "user", "content": "You have used all your tool calls. Reply now "
                                                            "with your final program."})
        else:
            code = extract_final(msg.get("content", ""))
            if code and calls == 0 and not force_final and not reminded:
                reminded = True                  # a final answer that was never tested: ask once to test it
                code = None
                messages.append({"role": "user", "content": UNTESTED_REMINDER})
                log(f"[{model} {cond} {task['id']} s{s} t{turns}] reminder: final answer without any test run")
            elif code:
                end_reason = "final"
                break
            else:
                nudges += 1
                if nudges > 2:
                    end_reason = "no_final_program"
                    break
                if data.get("done_reason") == "length":
                    note = "You ran out of output space. Be brief: either call the tool or reply with your final program."
                else:
                    note = "Reply with your final program: the whole program in a single ```algol code block."
                messages.append({"role": "user", "content": note})
                log(f"[{model} {cond} {task['id']} s{s} t{turns}] nudge ({data.get('done_reason')})")

        # guards: wall clock, context space
        used = (data.get("prompt_eval_count") or 0) + (data.get("eval_count") or 0)
        if not force_final and (time.time() - t0 > a.max_minutes * 60 or used + a.num_predict + 2000 > num_ctx):
            force_final = True
            why = "Time is up" if time.time() - t0 > a.max_minutes * 60 else "The conversation is getting too long"
            messages.append({"role": "user", "content": f"{why}. Reply now with your final program, "
                                                        "without calling the tool."})
        if turns >= a.max_calls + 8:              # hard stop (e.g. repeated invalid tool calls)
            end_reason = "turn_limit"
            break

    (sdir / "transcript.json").write_text(json.dumps(messages, indent=1), encoding="utf-8")
    rdir = sdir / "r0"
    if code and INLINE.search(no_strings(code)):
        ev = {"stage": "forbidden", "ok": False}
    else:
        ev = H.evaluate(code, rdir, task)
    last_ok = None
    if last_prog is not None:
        last_ok = H.evaluate(last_prog, sdir / "last_call_check", task)["ok"]
    compiled = [i + 1 for i, st in enumerate(call_stages) if st in ("ran", "run_error", "run_timeout")]
    return {"model": model, "cond": cond, "task": task["id"], "sample": s, "round": 0, "final": True,
            "stage": ev["stage"], "ok": ev["ok"], "matched": ev.get("matched"), "expected_n": len(task["expected"]),
            "end_reason": end_reason, "tool_calls": calls, "turns": turns, "nudges": nudges,
            "untested_reminder": reminded, "cleaned_calls": cleaned_calls,
            "call_stages": call_stages, "first_compile_call": compiled[0] if compiled else None,
            "last_call_ok": last_ok, "output_tokens": out_tokens, "wall_s": round(time.time() - t0, 1),
            "num_ctx": num_ctx}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--run-id", required=True)
    ap.add_argument("--models", required=True)
    ap.add_argument("--conds", default=",".join(CONDITIONS))
    ap.add_argument("--tasks", default="")
    ap.add_argument("--task-file", help="use this single task file instead of tasks/T*.json (for testing)")
    ap.add_argument("--samples", type=int, default=2)
    ap.add_argument("--max-calls", type=int, default=15)
    ap.add_argument("--max-minutes", type=float, default=75)
    ap.add_argument("--num-predict", type=int, default=20480, help="per model turn")
    ap.add_argument("--ctx-notes", type=int, default=65536)
    ap.add_argument("--ctx-spec", type=int, default=81920)
    ap.add_argument("--think", default="true")
    a = ap.parse_args()
    think = {"true": True, "false": False, "none": None}.get(a.think, a.think)

    rundir = H.ROOT / "runs" / a.run_id
    rundir.mkdir(parents=True, exist_ok=True)
    with (rundir / "config.jsonl").open("a", encoding="utf-8") as f:
        f.write(json.dumps({"started": time.strftime("%Y-%m-%d %H:%M:%S"), **vars(a)}) + "\n")
    results = rundir / "results.jsonl"
    done = set()
    if results.exists():
        for line in results.read_text(encoding="utf-8").splitlines():
            r = json.loads(line)
            if not str(r.get("end_reason") or "").startswith("ollama_error"):   # errored samples are re-run
                done.add((r["model"], r["cond"], r["task"], r["sample"]))

    if a.task_file:
        tasks = [json.loads(Path(a.task_file).read_text(encoding="utf-8"))]
    else:
        tasks = [json.loads(p.read_text(encoding="utf-8")) for p in sorted(H.TASKS.glob("T*.json"))]
        if a.tasks:
            tasks = [t for t in tasks if t["id"] in a.tasks.split(",")]

    def log(line):
        print(line, flush=True)

    for model in a.models.split(","):
        for cond in a.conds.split(","):
            for task in tasks:
                for s in range(1, a.samples + 1):
                    if (model, cond, task["id"], s) in done:
                        continue
                    sdir = rundir / H.safe(model) / cond / task["id"] / f"s{s}"
                    rec = run_sample(model, cond, task, s, sdir, a, think, log)
                    with results.open("a", encoding="utf-8") as f:
                        f.write(json.dumps(rec) + "\n")
                    log(f"[{model} {cond} {task['id']} s{s}] FINAL {rec['stage']:<12} ok={rec['ok']} "
                        f"calls={rec['tool_calls']} turns={rec['turns']} end={rec['end_reason']} "
                        f"last_call_ok={rec['last_call_ok']} {rec['wall_s']}s")
    print("RUN_COMPLETE", flush=True)


if __name__ == "__main__":
    sys.exit(main())
