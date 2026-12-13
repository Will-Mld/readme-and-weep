#!/usr/bin/env python3
"""Summarize runs/<run-id>/results.jsonl: pass rates per model x condition, per task, and failure stages."""
import collections
import json
import sys
from pathlib import Path

from hardcode_check import hardcoded

ROOT = Path(__file__).resolve().parent.parent


def main():
    run_id = sys.argv[1]
    rows = [json.loads(l) for l in (ROOT / "runs" / run_id / "results.jsonl").read_text().splitlines() if l.strip()]
    # A hard-coded program (no loop/procedure/jump, or the whole answer as literals) prints remembered or
    # guessed numbers: not a pass. See hardcode_check.py.
    faked = 0
    for r in rows:
        if r["stage"] in ("ok", "wrong_output") and hardcoded(run_id, r):
            r["stage"] = "hardcoded_" + r["stage"]
            faked += r["ok"]
            r["ok"] = False
    final = [r for r in rows if r.get("final")]
    first = [r for r in rows if r.get("round") == 0]

    def table(title, recs, key):
        groups = collections.defaultdict(list)
        for r in recs:
            groups[key(r)].append(r)
        print(f"\n== {title}")
        for k in sorted(groups):
            g = groups[k]
            ok = sum(r["ok"] for r in g)
            stages = collections.Counter(r["stage"] for r in g)
            print(f"  {' / '.join(k):45s} pass {ok}/{len(g)}   " +
                  ", ".join(f"{s}:{n}" for s, n in stages.most_common()))

    table("first attempt, model x condition", first, lambda r: (r["model"], r["cond"]))
    table("final (after repair rounds), model x condition", final, lambda r: (r["model"], r["cond"]))
    table("final, model x condition x task", final, lambda r: (r["model"], r["cond"], r["task"]))
    rounds = [r["round"] for r in final if r["ok"] and r["cond"].startswith("D")]
    if rounds:
        print(f"\nD: repair rounds needed by passing samples: {collections.Counter(rounds)}")
    if faked:
        print(f"\nNOTE: {faked} correct-output programs are hard-coded (hardcoded_ok: no loop/procedure/jump, "
              "or every expected value written into the source) and are not counted as passes")
    trunc = sum(1 for r in rows if r.get("done_reason") == "length")
    if trunc:
        print(f"\nWARNING: {trunc} replies hit num_predict (done_reason=length)")


if __name__ == "__main__":
    main()
