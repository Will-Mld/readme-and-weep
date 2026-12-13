"""Per-sample repair trajectories in condition D: stage per round, with MARST error counts.

Usage: python3 scripts/trajectories.py <run-id>
"tr12" means MARST rejected the program with 12 errors.
"""
import collections
import json
import re
import sys
from pathlib import Path

from hardcode_check import hardcoded

ROOT = Path(__file__).resolve().parent.parent


def main():
    run = sys.argv[1]
    traj = collections.defaultdict(list)
    for line in (ROOT / "runs" / run / "results.jsonl").read_text().splitlines():
        r = json.loads(line)
        if r["cond"] != "D_feedback":
            continue
        model = r["model"].replace(":", "_")
        log = ROOT / "runs" / run / model / r["cond"] / r["task"] / f"s{r['sample']}" / f"r{r['round']}" / "translate.log"
        stage = r["stage"]
        if stage == "translate":
            n = len(re.findall("error:", log.read_text(errors="replace"))) if log.exists() else "?"
            stage = f"tr{n}"
        elif stage in ("ok", "wrong_output") and hardcoded(run, r):
            stage = "hardcoded_" + stage
        traj[(r["model"], r["task"], r["sample"])].append(stage)
    for (model, task, sample), stages in sorted(traj.items()):
        print(f"{model:16} {task} s{sample}: " + " -> ".join(stages))


if __name__ == "__main__":
    main()
