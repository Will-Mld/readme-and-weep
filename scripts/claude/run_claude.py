#!/usr/bin/env python3
"""Runs attempts with Claude Code in print mode (isolated: no tools, settings, memory, CLAUDE.md), checks on the VM.
  run_claude.py RUN CONDS TASKS SAMPLES [--effort medium] [--model claude-opus-5-5] [--jobs 5] [--first 1]
Resumable: attempts already in runs/RUN/results.jsonl are skipped."""
import argparse, asyncio, json, os, time
from pathlib import Path
W = Path(os.environ.get("LAB_DIR", "."))                              # holds prompts/ and runs/
ISO = Path(os.environ.get("LAB_EMPTY_DIR", "/tmp/claude-empty"))       # an empty folder: the model starts here
ISO.mkdir(parents=True, exist_ok=True)
# two open ssh control sockets to the machine that compiles (one for the tool, one for the checker)
SOCK_T, SOCK_E = os.environ["LAB_SSH_SOCKET_TOOL"], os.environ["LAB_SSH_SOCKET_EVAL"]
FAM = lambda c: "tarn" if c.endswith("_tarn") else "velm" if c.endswith("_velm") else "algol"
AGENT = lambda c: c[0] in "EF"
REMIND = "You have not run your program yet. Test it with compile_and_run first, then reply with your final program."
ap = argparse.ArgumentParser()
ap.add_argument("run"); ap.add_argument("conds"); ap.add_argument("tasks"); ap.add_argument("samples", type=int)
ap.add_argument("--effort", default="medium"); ap.add_argument("--model", default="claude-opus-5-5")
ap.add_argument("--jobs", type=int, default=5); ap.add_argument("--first", type=int, default=1)
a = ap.parse_args()
R = W / "runs" / a.run; R.mkdir(parents=True, exist_ok=True); RES = R / "results.jsonl"
done = {(r["cond"], r["task"], r["sample"]) for r in map(json.loads, RES.read_text().splitlines()) if r["stage"] != "runner_error"} if RES.exists() else set()
STOP = asyncio.Event()

async def evaluate(cond, task, reply, out):
    for k in range(3):
        p = await asyncio.create_subprocess_exec("ssh", "-S", SOCK_E, "-o", "ForwardAgent=no", "vm",
            f"python3 ~/readme-and-weep/lab/labsrv.py eval {FAM(cond)}", stdin=-1, stdout=-1, stderr=-1)
        o, e = await p.communicate(json.dumps({"task": task, "reply": reply, "agent": AGENT(cond), "out": out}).encode())
        if p.returncode == 0: return json.loads(o.splitlines()[-1])
        await asyncio.sleep(3 * (k + 1))
    raise RuntimeError("eval: " + e.decode()[-400:])

async def attempt(cond, task, s):
    d = R / cond / task / f"s{s}"; d.mkdir(parents=True, exist_ok=True)
    rem = f"~/readme-and-weep/runs/{a.run}/{cond}/{task}/s{s}"
    prompt = (W / "prompts" / cond / f"{task}.txt").read_text()
    cmd = ["claude", "-p", "--model", a.model, "--effort", a.effort, "--restricted", "--setting-sources", "", "--strict-mcp-config",
           "--disable-slash-commands", "--no-session-persistence", "--tools", "", "--system-prompt", "Do what the user asks.",
           "--settings", '{"showThinkingSummaries":true}', "--input-format", "stream-json", "--output-format", "stream-json", "--verbose"]
    if AGENT(cond):
        cfg = {"mcpServers": {"lab": {"command": "ssh", "args": ["-S", SOCK_T, "-o", "ForwardAgent=no", "vm",
               f"python3 ~/readme-and-weep/lab/labsrv.py mcp {FAM(cond)} {task} {rem}/calls 15"]}}}
        (d / "mcp.json").write_text(json.dumps(cfg))
        cmd += ["--mcp-config", str(d / "mcp.json"), "--allowed-tools", "mcp__lab__compile_and_run"]
    env = {k: v for k, v in os.environ.items() if not k.startswith(("CLAUDE", "ANTHROPIC"))}
    env.update(CLAUDE_CODE_MAX_OUTPUT_TOKENS="32768", MCP_TOOL_TIMEOUT="300000", DISABLE_AUTOUPDATER="1")
    t0 = time.time()
    p = await asyncio.create_subprocess_exec(*cmd, cwd=ISO, env=env, stdin=-1, stdout=-1, stderr=(d / "stderr.txt").open("wb"), limit=1 << 26)
    raw = (d / "stream.jsonl").open("w")
    ncalls, init = 0, None
    async def turn(text):
        nonlocal ncalls, init
        p.stdin.write((json.dumps({"type": "user", "message": {"role": "user", "content": text}}) + "\n").encode()); await p.stdin.drain()
        while True:
            line = await p.stdout.readline()
            if not line: raise RuntimeError("claude ended: " + (d / "stderr.txt").read_text()[-400:])
            raw.write(line.decode()); m = json.loads(line)
            if m["type"] == "system" and m.get("subtype") == "init": init = m
            if m["type"] == "assistant":
                ncalls += sum(b["type"] == "tool_use" for b in m["message"]["content"])
            if m["type"] == "result":
                raw.flush()
                if m.get("is_error") and m.get("subtype") != "success" or m.get("api_error_status"):
                    raise RuntimeError("result: " + json.dumps(m)[:600])
                return m
    try:
        async with asyncio.timeout(2400):
            m = await turn(prompt); rounds, nudges, reminded, stages = 0, 0, False, []
            while True:
                ev = await evaluate(cond, task, m.get("result") or "", f"{rem}/r{rounds}")
                stages.append(ev["stage"])
                if AGENT(cond):
                    if ev["code"] and ncalls == 0 and not reminded: reminded = True; m = await turn(REMIND)
                    elif not ev["code"] and nudges < 2: nudges += 1; m = await turn("Reply with your final program: the whole program in a single fenced code block.")
                    else: break
                elif cond.startswith("D") and not ev["ok"] and rounds < 3: rounds += 1; m = await turn(ev["feedback"] or "Find and fix the error.")
                else: break
    finally:
        raw.close()
        if p.returncode is None:
            p.stdin.close()
            try: await asyncio.wait_for(p.wait(), 15)
            except asyncio.TimeoutError: p.kill()
    u, mu = m["usage"], m["modelUsage"]
    (d / "final.json").write_text(json.dumps({"result": m, "eval": ev}, indent=1))
    if ev["code"]: (d / "program.txt").write_text(ev["code"])
    tot = {k: sum(x[k] for x in mu.values()) for k in ("outputTokens", "inputTokens", "cacheReadInputTokens", "cacheCreationInputTokens", "costUSD")}
    return {"run": a.run, "cond": cond, "task": task, "sample": s, "effort": a.effort, "stage": ev["stage"], "ok": ev["ok"], "hard": ev["hard"],
            "matched": ev["matched"], "leaked": ev["leaked_words"], "rounds": rounds, "stages": stages, "tool_calls": ncalls, "reminded": reminded, "nudges": nudges,
            "stop": m.get("stop_reason"), "models": list(mu), "tools": (init or {}).get("tools"), "wall_s": round(time.time() - t0, 1), **tot}

async def main():
    jobs = [(c, t, s) for s in range(a.first, a.first + a.samples) for c in a.conds.split(",") for t in a.tasks.split(",") if (c, t, s) not in done]
    sem, fails = asyncio.Semaphore(a.jobs), 0
    print(len(jobs), "attempts", flush=True)
    async def one(j):
        nonlocal fails
        async with sem:
            if STOP.is_set(): return
            try: r = await attempt(*j)
            except Exception as e:
                fails += 1
                r = {"run": a.run, "cond": j[0], "task": j[1], "sample": j[2], "stage": "runner_error", "ok": False, "error": repr(e)[:800]}
                if fails >= 4: STOP.set()
            with RES.open("a") as f: f.write(json.dumps(r) + "\n")
            print(time.strftime("%H:%M:%S"), *j, r["stage"], "ok" if r["ok"] else "NO", f"calls={r.get('tool_calls')} rounds={r.get('rounds')} out={r.get('outputTokens')} {r.get('wall_s')}s", r.get("error", ""), flush=True)
    await asyncio.gather(*map(one, jobs))
    print("STOPPED after repeated errors" if STOP.is_set() else "RUN_COMPLETE", flush=True)
asyncio.run(main())
