"""Agent-mode tool use per model x condition: passes, tool calls, tested-vs-final, time.

Usage: python3 scripts/agent_stats.py [run-id]   (default agent1)
pass         genuine passes (hard-coded programs excluded, as in summarize.py)
calls        mean tool calls per sample; used15 = samples that used all 15
ran          samples where at least one call compiled and ran
last ok      samples whose last tool call printed the right answer
lost         last call was right but the final answer is not (the model broke a tested program)
unchecked    final answer passes but differs from the last tested program
"""
import json
import statistics
import sys
from pathlib import Path

from hardcode_check import hardcoded

ROOT = Path(__file__).resolve().parent.parent


def main():
    run = sys.argv[1] if len(sys.argv) > 1 else "agent1"
    rows = [json.loads(l) for l in (ROOT / "runs" / run / "results.jsonl").read_text().splitlines() if l.strip()]
    groups = {}
    for r in rows:
        r["genuine"] = bool(r["ok"]) and not hardcoded(run, r)
        groups.setdefault((r["cond"], r["model"]), []).append(r)
    print(f"{'condition / model':34} pass  calls used15  ran  last-ok  lost  reminder  cleaned  median-min")
    for (cond, model), g in sorted(groups.items()):
        n = len(g)
        calls = [r.get("tool_calls") or 0 for r in g]
        lost = sum(1 for r in g if r.get("last_call_ok") and not r["ok"])
        print(f"{cond + ' / ' + model:34} {sum(r['genuine'] for r in g)}/{n}  {statistics.mean(calls):5.1f}  "
              f"{sum(c >= 15 for c in calls):5}  {sum(r.get('first_compile_call') is not None for r in g):3}  "
              f"{sum(bool(r.get('last_call_ok')) for r in g):6}  {lost:4}  {sum(bool(r.get('untested_reminder')) for r in g):7}  "
              f"{sum((r.get('cleaned_calls') or 0) > 0 for r in g):7}  {statistics.median(r['wall_s'] for r in g) / 60:9.1f}")


if __name__ == "__main__":
    main()
