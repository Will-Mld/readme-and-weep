#!/bin/bash
# Run the remaining pilot1 models one after another, so that two models never compete for the GPU:
# waits until the gpt-oss run has finished, then for each model waits until its download is complete.
cd ~/projects/testai
until grep -q RUN_COMPLETE logs/pilot1_2026*.log 2>/dev/null; do sleep 60; done
for m in flint-1.1 qwen4:35b-a3b; do
  echo "$(date +%T) waiting for model $m"
  until ollama list | awk '{print $1}' | grep -q "^${m}"; do sleep 60; done
  echo "$(date +%T) running $m"
  python3 -u scripts/harness.py --run-id pilot1 --models "$m" --samples 3
done
echo "QUEUE_DONE $(date +%T)"
