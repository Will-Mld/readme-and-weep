#!/usr/bin/env python3
"""Run the one-shot harness (harness.py) or the agent harness (agent_harness.py) on the disguised language
Tarn (see disguise.py), without changing either harness: their prompts, program extraction, checking and
tool are swapped for Tarn versions here, before their main() runs.

  python3 scripts/run_disguised.py oneshot --run-id disguise1 --models M --conds C_tarn --samples 3 ...
  python3 scripts/run_disguised.py agent   --run-id disguise1 --models M --conds F_tarn --samples 4 ...

Conditions: C_tarn = Tarn report + Tarn notes + task, one answer (as C_spec_full);
            F_tarn = the same + the compile_and_run tool (as F_agent_spec).
Every program is kept twice: prog_tarn.txt (what the model wrote) and prog.alg (its ALGOL translation, which
MARST compiles and which hardcode_check/analyze_code read). leaks.json lists ALGOL words the model used.
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import agent_harness as AH  # noqa: E402
import disguise as D  # noqa: E402
import harness as H  # noqa: E402

H.SPEC = D.TARN_SPEC
H.CONDITIONS = {"C_tarn": ("rr_full.txt", 0)}
AH.CONDITIONS = {"F_tarn": "rr_full.txt"}

H.REPORT_INTRO = (f"Below is the defining document of the programming language {D.LANG}. Treat it as the "
                  "authoritative definition of the language.")
H.NOTES_INTRO = (f"Below are the notes for the {D.LANG} implementation that will compile your program "
                 "(how the symbols are typed, and the available input/output procedures).")
H.OUTPUT_RULES = (f"Write a complete {D.LANG} program that solves the task and can be compiled by the "
                  "implementation described above. Reply with the whole program in a single fenced code "
                  f"block that starts with ```{D.FENCE_LABEL} and ends with ```.")
AH.AGENT_RULES = (AH.AGENT_RULES.replace("ALGOL 60", D.LANG).replace("```algol", "```" + D.FENCE_LABEL))
AH.TOOL = {"type": "function", "function": {
    "name": "compile_and_run",
    "description": (f"Translate a complete {D.LANG} program with the {D.LANG} translator, compile it and run it. "
                    "Returns the translator or compiler messages if it does not compile; otherwise what the "
                    "program wrote to standard output and standard error."),
    "parameters": {"type": "object",
                   "properties": {"program": {"type": "string",
                                              "description": f"The complete {D.LANG} program text."}},
                   "required": ["program"]}}}
AH.FENCE_OPEN = re.compile(r"^\s*(`{3,}\s*[\w+-]*|" + D.FENCE_LABEL + r")\s*$", re.I)
H.extract_code = D.extract_code

SANITIZED = []          # (where, count): anything that still named ALGOL/MARST on its way to the model


def _translate(code, workdir):
    workdir.mkdir(parents=True, exist_ok=True)
    (workdir / "prog_tarn.txt").write_text(code, encoding="utf-8")
    alg, leaks = D.to_algol(code)
    (workdir / "leaks.json").write_text(json.dumps(leaks), encoding="utf-8")
    return alg, leaks


_evaluate = H.evaluate


def evaluate(code, workdir, task):
    if code is None:
        return _evaluate(None, workdir, task)
    alg, leaks = _translate(code, workdir)
    ev = _evaluate(alg, workdir, task)
    if "log" in ev:
        ev["log"] = D.to_tarn_messages(ev["log"])
    ev["leaked_words"] = sum(leaks.values())
    return ev


_compile_and_run = AH.compile_and_run


def compile_and_run(code, d, time_limit):
    alg, _ = _translate(code, d)
    stage, text = _compile_and_run(alg, d, time_limit)
    text = (text.replace("MARST rejected the program:", "The translator rejected the program:")
                .replace("MARST translated the program,", "The translator translated the program,"))
    return stage, D.to_tarn_messages(text)


def _guard(chat_fn, where):
    def chat(model, messages, *rest):
        for m in messages:
            if m.get("role") in ("user", "tool", "system") and isinstance(m.get("content"), str):
                m["content"], n = D.sanitize(m["content"])
                if n:
                    SANITIZED.append((where, n))
                    print(f"   disguise: replaced {n} ALGOL/MARST name(s) in a {m['role']} message", flush=True)
        return chat_fn(model, messages, *rest)
    return chat


H.evaluate = evaluate
AH.compile_and_run = compile_and_run
H.chat = _guard(H.chat, "oneshot")
AH.chat = _guard(AH.chat, "agent")


def main():
    mode = sys.argv.pop(1) if len(sys.argv) > 1 else ""
    if mode == "oneshot":
        return H.main()
    if mode == "agent":
        return AH.main()
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main())
