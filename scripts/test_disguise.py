"""Offline test of the disguised language Tarn, no Ollama needed (on the laptop, needs MARST).

Checks: the Tarn report and notes name no ALGOL; the prompts are clean; the reference solutions survive
ALGOL -> Tarn -> ALGOL and still pass; ALGOL words are caught as leaks and fail; MARST messages come back in
Tarn words; the agent loop works end to end in Tarn and sanitizes the harness's own ```algol nudge.

Usage: python3 scripts/disguise.py build && python3 scripts/test_disguise.py
"""
import json
import re
import sys
import tempfile
import types
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import run_disguised as RD  # noqa: E402  (patches harness and agent_harness)

D, H, AH = RD.D, RD.H, RD.AH
TASKS = {p.stem: json.loads(p.read_text(encoding="utf-8")) for p in sorted((H.ROOT / "tasks").glob("T*.json"))}
FORBIDDEN = re.compile(r"(?i)algol|marst|revised report|modified report|naur|backus|wittgenstein|outinteger")


def tmp():
    return Path(tempfile.mkdtemp())


def check_prompts():
    for tid, task in TASKS.items():
        for prompt in (H.build_prompt("C_tarn", task), AH.build_prompt("F_tarn", task, 15)):
            bad = FORBIDDEN.findall(prompt)
            assert not bad, (tid, bad)
            bold = [w for w in re.findall(r"\*\*([a-zA-Z]+)\*\*", prompt) if w in D.KEYWORDS]
            assert not bold, (tid, bold)
            assert "```tarn" in prompt
    tool = json.dumps(AH.TOOL)
    assert not FORBIDDEN.findall(tool), tool
    n = len(H.build_prompt("C_tarn", TASKS["T1"]))
    print(f"prompts clean; C_tarn prompt for T1 has {n} characters")


def check_references():
    for tid, task in TASKS.items():
        ref = (H.ROOT / "tasks" / "reference" / f"{tid}.alg").read_text(encoding="utf-8")
        tarn = D.to_tarn(ref)
        alg, leaks = D.to_algol(tarn)
        assert leaks == {}, (tid, leaks)
        assert alg == re.sub(r"\bgo\s+to\b", "goto", ref), tid
        assert not re.search(r"\b(begin|end|integer|procedure|outinteger)\b", D.TOKEN.sub(
            lambda m: "" if m.group(0).startswith('"') else m.group(0), tarn)), tid
        ev = H.evaluate(tarn, tmp(), task)
        assert ev["ok"] and ev["leaked_words"] == 0, (tid, ev)
    print("reference solutions: ALGOL -> Tarn -> ALGOL is exact, and all 4 pass in Tarn")


def check_leaks_and_messages():
    task = TASKS["T3"]
    ref = (H.ROOT / "tasks" / "reference" / "T3.alg").read_text(encoding="utf-8")
    ev = H.evaluate(ref, tmp(), task)                       # plain ALGOL submitted as Tarn
    assert ev["stage"] == "translate" and ev["leaked_words"] > 10, ev
    assert "qx" not in ev["log"] and ".alg" not in ev["log"], ev["log"][:500]
    # a Tarn program with a misplaced 'ra' (do): the message must quote the Tarn word
    bad = "ova kam i; ra i := 1; emitn(1, i) eki\n"
    d = tmp()
    stage, text = AH.compile_and_run(bad, d, 10)
    assert stage == "translate", (stage, text)
    assert "'ra'" in text and "'do'" not in text and not FORBIDDEN.findall(text), text
    assert (d / "prog_tarn.txt").read_text() == bad and "begin" in (d / "prog.alg").read_text()
    # an ALGOL library name is not available in Tarn
    stage, text = AH.compile_and_run("ova outinteger(1, 5) eki\n", tmp(), 10)
    assert stage == "translate" and "'outinteger'" in text and "qx" not in text, text
    # strings are not translated
    stage, text = AH.compile_and_run('ova emits(1, "begin ova end\\n") eki\n', tmp(), 10)
    assert stage == "ran" and "begin ova end" in text, text
    print("leaks fail as unknown identifiers; messages are in Tarn words; strings untouched")


PROG = "ova\n  emitn(1, 55); emitn(1, 120)\neki\n"
FINAL = {"content": "Here it is.\n```tarn\n" + PROG + "```\n"}
CALL = {"content": "", "tool_calls": [{"function": {"name": "compile_and_run",
                                                     "arguments": {"program": "```tarn\n" + PROG + "```"}}}]}
EMPTY = {"content": "I am still thinking."}


def scripted(replies, seen):
    replies = list(replies)

    def fake_chat(model, messages, num_ctx, num_predict, seed, think, tools):
        seen.append(json.dumps(messages) + json.dumps(tools))
        return {"message": replies.pop(0), "eval_count": 5, "prompt_eval_count": 100,
                "done_reason": "stop", "_wall_s": 0.0}
    return fake_chat


def check_agent_loop():
    seen = []
    AH.chat = RD._guard(scripted([CALL, EMPTY, FINAL], seen), "test")
    task = json.loads((H.ROOT / "tasks" / "test" / "X0.json").read_text(encoding="utf-8"))
    task["prompt"] = "Print 55 and 120."
    a = types.SimpleNamespace(max_calls=3, max_minutes=5, num_predict=1000, ctx_notes=8192, ctx_spec=8192)
    sdir = tmp() / "s1"
    rec = AH.run_sample("fake", "F_tarn", task, 1, sdir, a, None, print)
    assert rec["ok"] and rec["last_call_ok"] and rec["call_stages"] == ["ran"] and rec["cleaned_calls"] == 1, rec
    assert rec["nudges"] == 1, rec
    sent = "\n".join(seen)
    assert not FORBIDDEN.findall(sent), FORBIDDEN.findall(sent)[:5]
    assert "```tarn code block" in sent                     # the harness's own nudge, sanitized
    assert (sdir / "r0" / "prog_tarn.txt").exists() and (sdir / "r0" / "prog.alg").exists()
    print("agent loop runs in Tarn; nothing sent to the model names ALGOL or MARST")


def main():
    report = (D.TARN_SPEC / "rr_full.txt").read_text(encoding="utf-8")
    assert not FORBIDDEN.findall(report)
    check_prompts()
    check_references()
    check_leaks_and_messages()
    check_agent_loop()
    print("DISGUISE_TEST_OK")


if __name__ == "__main__":
    main()
