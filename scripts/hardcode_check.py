"""Flag programs that print an answer from literals instead of computing it.

Usage: python3 scripts/hardcode_check.py <run-id> [--all]
For every final ok / wrong_output program (or every program with --all), count how many of
the task's expected values (|v| >= 3) appear as integer literals in the source, and how many
loops/procedures/jumps it has. Two kinds of program are hard-coded:
- no loop, procedure or jump: it cannot compute any of the tasks, so it only prints remembered
  or guessed numbers ("no algorithm");
- every expected value (at least 2 of them) written into the source as a literal: the answer is
  stored, e.g. in an array printed by a loop (added 2026-12-12 after flint did this on T3).
summarize.py and trajectories.py use hardcoded() to keep such programs out of the pass counts.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONTROL = re.compile(r"\bfor\b|\bprocedure\b|\bgo\s*to\b|\bwhile\b")
_EXPECTED = {}


def prog_path(run, r):
    model = r["model"].replace(":", "_")
    return ROOT / "runs" / run / model / r["cond"] / r["task"] / f"s{r['sample']}" / f"r{r['round']}" / "prog.alg"


def expected_big(task):
    """The task's expected integer values with |v| >= 3 (small ones occur in any program)."""
    if not _EXPECTED:
        _EXPECTED.update({p.stem: json.loads(p.read_text())["expected"] for p in (ROOT / "tasks").glob("T*.json")})
    return [v for v in _EXPECTED.get(task, []) if isinstance(v, int) and abs(v) >= 3]


def literal_hits(src, task):
    """(how many expected values appear as literals in src, how many there are)"""
    lits = set(re.findall(r"-?\d+", src))
    big = expected_big(task)
    return sum(str(v) in lits for v in big), len(big)


def answer_in_source(src, task):
    hits, n = literal_hits(src, task)
    return n >= 2 and hits == n


def hardcoded(run, r):
    """True if the program that ran is hard-coded (see the module docstring); None if there is no program."""
    p = prog_path(run, r)
    if not p.exists():
        return None
    src = p.read_text(errors="replace")
    return not CONTROL.search(src) or answer_in_source(src, r["task"])


def main():
    run = sys.argv[1]
    show_all = "--all" in sys.argv
    for line in (ROOT / "runs" / run / "results.jsonl").read_text().splitlines():
        r = json.loads(line)
        if not r.get("final"):
            continue
        if not show_all and r["stage"] not in ("ok", "wrong_output"):
            continue
        prog = prog_path(run, r)
        if not prog.exists():
            continue
        src = prog.read_text(errors="replace")
        hits, n = literal_hits(src, r["task"])
        control = len(CONTROL.findall(src))
        verdict = ""
        if control == 0:
            verdict = "NO ALGORITHM, " + ("prints the known answer" if n and hits >= n / 2 else "prints guessed numbers")
        elif answer_in_source(src, r["task"]):
            verdict = "ANSWER IN THE SOURCE: every expected value is a literal"
        print(f"{r['model']:16} {r['cond']:12} {r['task']} s{r['sample']} r{r['round']} {r['stage']:12} "
              f"expected-literals {hits:2}/{n:2}  loops/procs {control:2}  {verdict}")


if __name__ == "__main__":
    main()
