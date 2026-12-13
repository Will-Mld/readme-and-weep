#!/bin/bash
# More qwen4 attempts for E and F (user's request 2026-12-12): samples 3..10, giving 10 per task per condition,
# to tell whether E 5/8 vs F 7/8 is a real difference. Same harness and settings as agent1; seeds differ by sample.
# Interleaved by sample, so E and F stay balanced if the run is stopped early.
cd ~/projects/testai
M=qwen4:35b-a3b
for n in 3 4 5 6 7 8 9 10; do
  for cond in E_agent_notes F_agent_spec; do
    echo "=== $(date +%T) $M / $cond / sample $n"
    python3 -u scripts/agent_harness.py --run-id agent1 --models "$M" --conds "$cond" --samples $n
  done
done
echo "AGENT1_MORE_DONE $(date +%T)"
