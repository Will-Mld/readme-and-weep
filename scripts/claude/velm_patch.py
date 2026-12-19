"""Velm: the repo's harnesses with Velm texts and translator (same method as the repo's run_disguised.py for Tarn)."""
import json, re, sys
from pathlib import Path
import agent_harness as AH, harness as H
sys.path.insert(0, str(H.ROOT / "velm"))
import velm as V
H.SPEC = H.ROOT / "spec" / "velm"
H.CONDITIONS = {"A_velm": (None, 0), "C_velm": ("rr_full.txt", 0)}
AH.CONDITIONS = {"E_velm": None, "F_velm": "rr_full.txt"}
L = V.LANG
H.REPORT_INTRO = f"Below is the defining document of the programming language {L}. Treat it as the authoritative definition of the language."
H.NOTES_INTRO = (f"Below are the notes for the {L} implementation that will compile your program "
                 "(how the symbols are typed, and the available input/output procedures).")
H.OUTPUT_RULES = (f"Write a complete {L} program that solves the task and can be compiled by the implementation described above. "
                  f"Reply with the whole program in a single fenced code block that starts with ```{V.FENCE_LABEL} and ends with ```.")
AH.AGENT_RULES = AH.AGENT_RULES.replace("an ALGOL 60", f"a {L}").replace("ALGOL 60", L).replace("```algol", "```" + V.FENCE_LABEL)
AH.TOOL = {"type": "function", "function": {"name": "compile_and_run",
    "description": (f"Translate a complete {L} program with the {L} translator, compile it and run it. Returns the translator or compiler "
                    "messages if it does not compile; otherwise what the program wrote to standard output and standard error."),
    "parameters": {"type": "object", "properties": {"program": {"type": "string", "description": f"The complete {L} program text."}}, "required": ["program"]}}}
AH.FENCE_OPEN = re.compile(r"^\s*(`{3,}\s*[\w+-]*|" + V.FENCE_LABEL + r")\s*$", re.I)
H.extract_code = V.extract_code
_ev, _car = H.evaluate, AH.compile_and_run
def _tr(code, d):
    d.mkdir(parents=True, exist_ok=True); (d / "prog_velm.txt").write_text(code, encoding="utf-8")
    alg, err, leaks = V.to_algol(code); (d / "leaks.json").write_text(json.dumps(leaks)); return alg, err, leaks
def evaluate(code, d, task):
    if code is None: return _ev(None, d, task)
    alg, err, leaks = _tr(code, d)
    ev = {"stage": "translate", "ok": False, "log": err} if alg is None else _ev(alg if alg.endswith("\n") else alg + "\n", d, task)
    if ev.get("log"): ev["log"] = V.to_velm_messages(ev["log"])
    ev["leaked_words"] = sum(leaks.values()); return ev
def compile_and_run(code, d, limit):
    alg, err, _ = _tr(code, d)
    if alg is None: return "translate", "The translator rejected the program:\n" + V.to_velm_messages(err)
    stage, text = _car(alg, d, limit)
    text = text.replace("MARST rejected the program:", "The translator rejected the program:").replace("MARST translated the program,", "The translator translated the program,")
    return stage, V.sanitize(V.to_velm_messages(text))[0]
H.evaluate, AH.compile_and_run = evaluate, compile_and_run
