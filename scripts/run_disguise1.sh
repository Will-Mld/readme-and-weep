#!/bin/bash
# Disguised-language control (user's request 2026-12-12): qwen4 on "Tarn", which is ALGOL 60 with renamed words
# (scripts/disguise.py). Same settings as pilot1 C_spec_full (one answer) and agent1 F_agent_spec (agent).
# Starts after the extra agent1 samples (run_agent1_more.sh) are done, so the GPU runs one job at a time.
cd ~/projects/testai
M=qwen4:35b-a3b
until grep -q AGENT1_MORE_DONE logs/agent1_more_*.log 2>/dev/null; do sleep 300; done
echo "$(date +%T) agent1 extra samples are complete, starting disguise1"
python3 scripts/disguise.py build || exit 1
python3 scripts/test_disguise.py || exit 1
echo "=== $(date +%T) $M / C_tarn"
python3 -u scripts/run_disguised.py oneshot --run-id disguise1 --models "$M" --conds C_tarn --samples 3 \
  --num-predict 32768 --ctx-notes 49152 --ctx-spec 65536
echo "=== $(date +%T) $M / F_tarn"
python3 -u scripts/run_disguised.py agent --run-id disguise1 --models "$M" --conds F_tarn --samples 4
echo "DISGUISE1_DONE $(date +%T)"
