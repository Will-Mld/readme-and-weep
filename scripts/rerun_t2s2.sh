#!/bin/bash
# Rerun qwen4 E_agent_notes T2 sample 2 after agent1 is complete (user's request, 2026-12-11).
# The original attempt was hit by a 67-minute laptop suspend (about 17:45-18:52 CET): the suspend used up its
# 75-minute limit, broke CUDA (HTTP 500), and the Ollama restart that fixed CUDA cut one turn short.
# The original record and folder are kept in runs/_superseded_agent1_suspend.
cd ~/projects/testai
until grep -q AGENT1_DONE logs/agent1_20261211_131351.log 2>/dev/null; do sleep 300; done
echo "$(date +%T) agent1 is complete, moving the interrupted attempt aside"
python3 - <<'EOF'
import json, shutil
from pathlib import Path
root = Path.home() / "projects" / "testai"
run, dst = root / "runs" / "agent1", root / "runs" / "_superseded_agent1_suspend"
key = ("qwen4:35b-a3b", "E_agent_notes", "T2", 2)
keep, moved = [], []
for line in (run / "results.jsonl").read_text(encoding="utf-8").splitlines():
    r = json.loads(line)
    (moved if (r["model"], r["cond"], r["task"], int(r["sample"])) == key else keep).append(line)
dst.mkdir(parents=True, exist_ok=True)
with (dst / "results.jsonl").open("a", encoding="utf-8") as f:
    f.write("".join(l + "\n" for l in moved))
(run / "results.jsonl").write_text("".join(l + "\n" for l in keep), encoding="utf-8")
src = run / "qwen4_35b-a3b" / "E_agent_notes" / "T2" / "s2"
if src.exists():
    tgt = dst / "qwen4_35b-a3b" / "E_agent_notes" / "T2" / "s2"
    tgt.parent.mkdir(parents=True, exist_ok=True)
    shutil.move(str(src), str(tgt))
print(f"moved {len(moved)} record(s) and the sample folder to {dst}")
EOF
echo "=== $(date +%T) rerun qwen4:35b-a3b / E_agent_notes / T2 s2"
python3 -u scripts/agent_harness.py --run-id agent1 --models qwen4:35b-a3b --conds E_agent_notes --tasks T2 --samples 2
echo "RERUN_DONE $(date +%T)"
