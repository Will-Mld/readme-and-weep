#!/usr/bin/env python3
"""Runs on the cloud machine. Reuses the repo's own prompts, tool and checks; only the model call is elsewhere.
  labsrv.py prompts FAMILY OUTDIR            write every prompt of the family
  labsrv.py eval    FAMILY  < job.json       check one reply; prints one JSON line
  labsrv.py mcp     FAMILY TASK OUTDIR MAX   compile_and_run tool as an MCP server on stdin/stdout
FAMILY: algol | tarn | velm"""
import json, os, re, subprocess, sys, threading
from pathlib import Path

FAMILY = sys.argv[2]
REPO = Path.home() / "readme-and-weep" / ("velm-repo" if FAMILY == "velm" else "repo")
sys.path.insert(0, str(REPO / "scripts"))
import agent_harness as AH, harness as H, hardcode_check as HC  # noqa: E402

if FAMILY == "tarn":
    import run_disguised  # noqa: F401  (patches H and AH)
elif FAMILY == "velm":
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import velm_patch  # noqa: F401

ONESHOT = {"algol": ["A_notes", "B_spec_noex", "C_spec_full", "D_feedback"], "tarn": ["C_tarn"], "velm": ["A_velm", "C_velm"]}[FAMILY]
AGENT = {"algol": ["E_agent_notes", "F_agent_spec"], "tarn": ["F_tarn"], "velm": ["E_velm", "F_velm"]}[FAMILY]

# ---- a program that prints without end must not fill the memory
CAP, _run = 5_000_000, subprocess.run
def run(cmd, **kw):
    if cmd != ["./prog"]:
        return _run(cmd, **kw)
    t = kw["timeout"]
    p = subprocess.Popen(cmd, cwd=kw["cwd"], stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                         start_new_session=True, preexec_fn=AH._limits(t))
    buf = {1: bytearray(), 2: bytearray()}
    def rd(f, k):
        while True:
            b = f.read1(65536)
            if not b: return
            buf[k] += b
            if len(buf[k]) > CAP: p.kill(); return
    th = [threading.Thread(target=rd, args=a, daemon=True) for a in ((p.stdout, 1), (p.stderr, 2))]
    [x.start() for x in th]
    try:
        p.wait(t)
    except subprocess.TimeoutExpired:
        p.kill(); p.wait()
        raise subprocess.TimeoutExpired(cmd, t, output=bytes(buf[1][:CAP]))
    [x.join(5) for x in th]
    d = lambda k: bytes(buf[k][:CAP]).decode(errors="replace")
    return subprocess.CompletedProcess(cmd, p.returncode, d(1), d(2))
subprocess.run = run

def task(tid):
    p = REPO / "tasks" / f"{tid}.json"
    return json.loads((p if p.exists() else REPO / "tasks/test" / f"{tid}.json").read_text())

def prompts(out):
    out = Path(out)
    for c in ONESHOT + AGENT:
        for tid in ("X0", "T1", "T2", "T3", "T4", "H1", "H2", "H3", "H4"):
            if tid[0] == "H" and not (REPO / "tasks/test" / f"{tid}.json").exists(): continue
            (out / c).mkdir(parents=True, exist_ok=True)
            txt = H.build_prompt(c, task(tid)) if c in ONESHOT else AH.build_prompt(c, task(tid), 15)
            (out / c / f"{tid}.txt").write_text(txt, encoding="utf-8")

def evaluate():
    j = json.load(sys.stdin)
    t, d = task(j["task"]), Path(j["out"]).expanduser()
    code = AH.extract_final(j["reply"]) if j["agent"] else H.extract_code(j["reply"])
    d.mkdir(parents=True, exist_ok=True)
    (d / "reply.md").write_text(j["reply"], encoding="utf-8")
    if code and AH.INLINE.search(AH.no_strings(code)):
        ev = {"stage": "forbidden", "ok": False}
    else:
        ev = H.evaluate(code, d, t)
    alg = d / "prog.alg"
    src = alg.read_text(errors="replace") if code and alg.exists() else ""
    hard = bool(src) and (not HC.CONTROL.search(src) or HC.answer_in_source(src, j["task"]))
    fb = None if ev["ok"] else H.feedback_message(ev)
    if hard and ev["ok"]:
        ev["stage"], ev["ok"] = "hardcoded", False
    print(json.dumps({**{k: ev.get(k) for k in ("stage", "ok", "matched", "got_n", "expected_n", "leaked_words")},
                      "hard": hard, "code": code, "feedback": fb, "log": (ev.get("log") or "")[:1500],
                      "stdout": (ev.get("stdout") or "")[:1500]}))

def mcp():
    tid, out, mx = sys.argv[3], Path(sys.argv[4]).expanduser(), int(sys.argv[5])
    t, calls, f = task(tid), 0, AH.TOOL["function"]
    out.mkdir(parents=True, exist_ok=True)
    tool = {"name": f["name"], "description": f["description"], "inputSchema": f["parameters"]}
    for line in sys.stdin:
        try: m = json.loads(line)
        except ValueError: continue
        if "id" not in m: continue
        meth, r = m.get("method"), {}
        if meth == "initialize":
            r = {"protocolVersion": m["params"].get("protocolVersion", "2025-06-18"), "capabilities": {"tools": {}},
                 "serverInfo": {"name": "lab", "version": "1"}}
        elif meth == "tools/list":
            r = {"tools": [tool]}
        elif meth == "tools/call":
            prog = (m["params"].get("arguments") or {}).get("program")
            if calls >= mx:
                text = "Tool call limit reached. Reply now with your final program, without calling the tool."
            elif not isinstance(prog, str) or not prog.strip():
                text = "error: call compile_and_run with one argument, program: the complete program text."
            else:
                calls += 1
                stage, text = AH.compile_and_run(AH.clean_program(prog), out / f"c{calls:02d}", t.get("time_limit", 20))
                with (out / "calls.jsonl").open("a") as fh:
                    fh.write(json.dumps({"n": calls, "stage": stage, "program": prog, "text": text}) + "\n")
                if calls >= mx:
                    text += "\n\nYou have used all your tool calls. Reply now with your final program."
            r = {"content": [{"type": "text", "text": text}]}
        elif meth != "ping":
            print(json.dumps({"jsonrpc": "2.0", "id": m["id"], "error": {"code": -32601, "message": "unknown method"}}), flush=True)
            continue
        print(json.dumps({"jsonrpc": "2.0", "id": m["id"], "result": r}), flush=True)

{"prompts": lambda: prompts(sys.argv[3]), "eval": evaluate, "mcp": mcp}[sys.argv[1]]()
