#!/bin/bash
# Agent mode (conditions E and F) as a separate test: starts only after pilot1 (conditions A-D) is complete.
# E = notes + compiler tool, F = full report + notes + compiler tool. Models one after another.
cd ~/projects/testai
MODELS="gpt-oss:latest flint-1.1 qwen4:35b-a3b"
until grep -q PILOT1_DONE logs/pilot1_2026*.log 2>/dev/null; do sleep 120; done
echo "$(date +%T) pilot1 is complete, starting agent1"
# smoke test of the tool-calling protocol on a toy task (separate run id, not part of the results)
for m in $MODELS; do
  echo "=== $(date +%T) smoke test $m"
  python3 -u scripts/agent_harness.py --run-id agent1_smoke --models "$m" --conds E_agent_notes \
    --task-file tasks/test/X0.json --samples 1 --max-calls 3 --num-predict 8192 --ctx-notes 65536
done
for cond in E_agent_notes F_agent_spec; do
  for m in $MODELS; do
    echo "=== $(date +%T) $m / $cond"
    python3 -u scripts/agent_harness.py --run-id agent1 --models "$m" --conds "$cond" --samples 2
  done
done
echo "AGENT1_DONE $(date +%T)"
