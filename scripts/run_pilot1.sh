#!/bin/bash
# pilot1, all models: one condition at a time across all models (A, then C, then B, then D),
# so that cross-model comparisons are available early. Models run one after another (never two on the GPU).
# Resumable: the harness skips items already in runs/pilot1/results.jsonl.
cd ~/projects/testai
MODELS="gpt-oss:latest flint-1.1 qwen4:35b-a3b"
for cond in A_notes C_spec_full B_spec_noex D_feedback; do
  for m in $MODELS; do
    until ollama list | awk '{print $1}' | grep -q "^${m}"; do echo "$(date +%T) waiting for $m"; sleep 60; done
    echo "=== $(date +%T) $m / $cond"
    python3 -u scripts/harness.py --run-id pilot1 --models "$m" --conds "$cond" --samples 3 \
      --num-predict 32768 --ctx-notes 49152 --ctx-spec 65536
  done
done
echo "PILOT1_DONE $(date +%T)"
