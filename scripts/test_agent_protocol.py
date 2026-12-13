"""Offline test of the agent loop, no Ollama needed: a scripted fake model checks the
"test before the final answer" reminder, the fence cleaning of tool input, and the final evaluation.

Usage (on the laptop, needs MARST): python3 scripts/test_agent_protocol.py
"""
import json
import sys
import tempfile
import types
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import agent_harness as A  # noqa: E402

PROG = "begin\n  outinteger(1, 55); outinteger(1, 120)\nend\n"
FINAL = {"content": "Here it is.\n```algol\n" + PROG + "```\n"}
CALL = {"content": "", "tool_calls": [{"function": {"name": "compile_and_run",
                                                     "arguments": {"program": "```algol\n" + PROG + "```"}}}]}


def scripted(replies):
    replies = list(replies)

    def fake_chat(model, messages, num_ctx, num_predict, seed, think, tools):
        return {"message": replies.pop(0), "eval_count": 5, "prompt_eval_count": 100,
                "done_reason": "stop", "_wall_s": 0.0}
    return fake_chat


def run(replies):
    A.chat = scripted(replies)
    task = json.loads((A.H.ROOT / "tasks" / "test" / "X0.json").read_text(encoding="utf-8"))
    task["prompt"] = "Print 55 and 120."
    a = types.SimpleNamespace(max_calls=3, max_minutes=5, num_predict=1000, ctx_notes=8192, ctx_spec=8192)
    d = Path(tempfile.mkdtemp())
    return A.run_sample("fake", "E_agent_notes", task, 1, d / "s1", a, None, print), d / "s1"


def main():
    # clean_program
    assert A.clean_program("```algol\n" + PROG + "```") == PROG
    assert A.clean_program("algol\n" + PROG) == PROG
    assert A.clean_program("ALGOL 60\n\n" + PROG + "\n```\n") == PROG
    assert A.clean_program(PROG) == PROG
    assert A.clean_program("comment x;\n" + PROG) == "comment x;\n" + PROG

    # untested final answer -> one reminder -> fenced tool call (cleaned, runs) -> final accepted
    rec, sdir = run([FINAL, CALL, FINAL])
    assert rec["untested_reminder"] is True, rec
    assert rec["tool_calls"] == 1 and rec["call_stages"] == ["ran"], rec
    assert rec["cleaned_calls"] == 1 and (sdir / "calls" / "c01" / "prog_raw.alg").exists(), rec
    assert rec["ok"] is True and rec["last_call_ok"] is True and rec["end_reason"] == "final", rec
    prompt = (sdir / "prompt.txt").read_text(encoding="utf-8")
    assert "must test your program" in prompt

    # a second untested final answer is accepted (the reminder is given only once)
    rec, _ = run([FINAL, FINAL])
    assert rec["untested_reminder"] is True and rec["tool_calls"] == 0 and rec["end_reason"] == "final", rec

    # tested first, then final: no reminder
    rec, _ = run([CALL, FINAL])
    assert rec["untested_reminder"] is False and rec["ok"] is True, rec
    print("AGENT_PROTOCOL_TEST_OK")


if __name__ == "__main__":
    main()
