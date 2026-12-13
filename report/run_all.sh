#!/usr/bin/env bash
# Run the whole experiment, or parts of it, and build a report.
# Every step is resumable: rerun the same command and finished attempts are skipped.
#
# Usage: report/run_all.sh [options]
#   -m MODELS   comma-separated Ollama models          (default: gpt-oss:latest,flint-1.1,qwen4:35b-a3b)
#   -r PREFIX   run-id prefix: runs PREFIX-oneshot, PREFIX-agent, PREFIX-tarn   (default: exp)
#   -s N        samples per task, one-answer conditions A-D and C-Tarn         (default: 3)
#   -a N        samples per task, tool conditions E/F                            (default: 2)
#   -A N        samples per task, tool condition F-Tarn                          (default: 4)
#   -t TASKS    comma-separated task ids                                         (default: all)
#   -c CONDS    one-answer conditions, in this order    (default: A_notes,C_spec_full,B_spec_noex,D_feedback)
#   -e CONDS    tool conditions                         (default: E_agent_notes,F_agent_spec)
#   -T MODEL    model for the disguised-language control; "" skips it          (default: qwen4:35b-a3b)
#   -p STEPS    steps to run, comma-separated: setup,refs,oneshot,agent,tarn,report  (default: all)
#   -o DIR      report folder                                                    (default: report-PREFIX)
#
# Examples:
#   report/run_all.sh -m qwen4:35b-a3b -r q1 -s 1 -a 1 -t T1,T3      # a quick look: about 2-3 hours
#   report/run_all.sh                                                 # the full experiment: about 4 days
#
# Run it inside tmux (tmux new -s exp), and stop the laptop from sleeping first (see how-to-run.md).
set -euo pipefail
cd "$(dirname "$0")/.."                      # the project folder

MODELS="gpt-oss:latest,flint-1.1,qwen4:35b-a3b"; PREFIX=exp; S=3; SA=2; ST=4; TASKS=""
ONESHOT="A_notes,C_spec_full,B_spec_noex,D_feedback"; AGENT="E_agent_notes,F_agent_spec"
TARN_MODEL="qwen4:35b-a3b"; STEPS="setup,refs,oneshot,agent,tarn,report"; OUT=""
while getopts "m:r:s:a:A:t:c:e:T:p:o:h" o; do
  case $o in
    m) MODELS=$OPTARG;; r) PREFIX=$OPTARG;; s) S=$OPTARG;; a) SA=$OPTARG;; A) ST=$OPTARG;; t) TASKS=$OPTARG;;
    c) ONESHOT=$OPTARG;; e) AGENT=$OPTARG;; T) TARN_MODEL=$OPTARG;; p) STEPS=$OPTARG;; o) OUT=$OPTARG;;
    *) sed -n '2,22p' "$0"; exit 1;;
  esac
done
OUT=${OUT:-report-$PREFIX}
has() { [[ ",$STEPS," == *",$1,"* ]]; }
say() { echo "=== $(date '+%F %T') $*"; }
TASKARG=(); [ -n "$TASKS" ] && TASKARG=(--tasks "$TASKS")

# Settings used in the experiment (see how-to-run.md for why):
ONESHOT_OPTS=(--num-predict 32768 --ctx-notes 49152 --ctx-spec 65536)
AGENT_OPTS=(--num-predict 20480 --ctx-notes 65536 --ctx-spec 81920 --max-calls 15 --max-minutes 75)

if has setup; then
  say "setup"
  command -v ollama >/dev/null || { echo "Ollama is not installed: https://ollama.com/download"; exit 1; }
  curl -sf http://localhost:11434/api/version >/dev/null || { echo "Ollama is not running"; exit 1; }
  command -v gcc >/dev/null || { echo "gcc is missing (sudo apt install build-essential)"; exit 1; }
  for m in ${MODELS//,/ } $TARN_MODEL; do
    ollama list | awk '{print $1}' | grep -qx "$m\(:latest\)\?" || { say "pulling $m"; ollama pull "$m"; }
  done
  if [ ! -x tools/marst/bin/marst ]; then
    say "building GNU MARST 2.8"
    mkdir -p downloads/marst && pushd downloads/marst >/dev/null
    wget -q -N https://ftp.gnu.org/gnu/marst/marst-2.8.tar.gz https://ftp.gnu.org/gnu/marst/marst-2.8.tar.gz.sig
    echo "d77f4703b0b44b50be57908f9d556ee6c3bedd97d638c42949d6aec84f8070ba  marst-2.8.tar.gz" | sha256sum -c -
    rm -rf marst-2.8 && tar xzf marst-2.8.tar.gz && cd marst-2.8
    ./configure --prefix="$(cd ../../.. && pwd)/tools/marst" >/dev/null && make -j"$(nproc)" >/dev/null && make install >/dev/null
    popd >/dev/null
  fi
fi

if has refs; then
  say "reference solutions through the same checks"
  python3 scripts/check_references.py
fi

if has oneshot; then
  for cond in ${ONESHOT//,/ }; do            # one condition across all models, then the next
    for m in ${MODELS//,/ }; do
      say "$m / $cond"
      python3 -u scripts/harness.py --run-id "$PREFIX-oneshot" --models "$m" --conds "$cond" --samples "$S" \
        "${ONESHOT_OPTS[@]}" "${TASKARG[@]}"
    done
  done
  python3 scripts/summarize.py "$PREFIX-oneshot" || true
fi

if has agent; then
  for m in ${MODELS//,/ }; do
    for cond in ${AGENT//,/ }; do
      say "$m / $cond"
      python3 -u scripts/agent_harness.py --run-id "$PREFIX-agent" --models "$m" --conds "$cond" --samples "$SA" \
        "${AGENT_OPTS[@]}" "${TASKARG[@]}"
    done
  done
  python3 scripts/agent_stats.py "$PREFIX-agent" || true
fi

if has tarn && [ -n "$TARN_MODEL" ]; then
  say "Tarn: build and check the disguised texts"
  python3 scripts/disguise.py build
  python3 scripts/test_disguise.py
  say "$TARN_MODEL / C_tarn"
  python3 -u scripts/run_disguised.py oneshot --run-id "$PREFIX-tarn" --models "$TARN_MODEL" --conds C_tarn \
    --samples "$S" "${ONESHOT_OPTS[@]}" "${TASKARG[@]}"
  say "$TARN_MODEL / F_tarn"
  python3 -u scripts/run_disguised.py agent --run-id "$PREFIX-tarn" --models "$TARN_MODEL" --conds F_tarn \
    --samples "$ST" "${AGENT_OPTS[@]}" "${TASKARG[@]}"
fi

if has report; then
  say "report -> $OUT"
  python3 scripts/build_report.py --out "$OUT" --oneshot "$PREFIX-oneshot" --agent "$PREFIX-agent" --tarn "$PREFIX-tarn"
fi
say "done"
