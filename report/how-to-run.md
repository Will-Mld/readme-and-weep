# How to run it

[Report](../README.md)

## What was used

| | |
|---|---|
| Machine | laptop, Intel i9-13980HX (24 cores), 62 GB RAM, NVIDIA RTX 2000 Ada Laptop 8 GB, Debian 13 |
| Ollama | 0.40.21, NVIDIA driver 550 (CUDA 12.4) |
| Models | `gpt-oss:latest` (13 GB), `flint-1.1` (24 GB), `qwen4:35b-a3b` (36 GB) |
| Compiler | GNU MARST 2.8 (ALGOL 60 → C), gcc |
| Scripts | Python 3.13, standard library only |

Models bigger than the GPU run partly on the CPU; that works, only slower. 62 GB of RAM was enough for qwen4
with a 65k context.

## Quick start

```bash
cd ~/projects/testai                      # the project folder
tmux new -s exp                           # long runs: keep them in tmux
report/run_all.sh -m qwen4:35b-a3b -r try1 -s 1 -a 1 -t T1,T3
```

[`run_all.sh`](run_all.sh) checks the setup, pulls missing models, builds MARST if needed and runs the reference
solutions. It then runs every condition and builds a report in `report-try1/`. Its options:

| Option | Meaning | Default |
|---|---|---|
| `-m` | models, comma-separated | `gpt-oss:latest,flint-1.1,qwen4:35b-a3b` |
| `-r` | run-id prefix: results go to `runs/<prefix>-oneshot`, `-agent`, `-tarn` | `exp` |
| `-s` | samples per task, one-answer conditions | 3 |
| `-a` / `-A` | samples per task, tool conditions / Tarn tool condition | 2 / 4 |
| `-t` | tasks | all (T1–T4) |
| `-c` / `-e` | one-answer / tool conditions to run | A, C, B, D / E, F |
| `-T` | model for the Tarn control (`""` to skip) | `qwen4:35b-a3b` |
| `-p` | steps: `setup,refs,oneshot,agent,tarn,report` | all |
| `-o` | report folder | `report-<prefix>` |

- **Everything is resumable.** Run the same command again after a crash or a reboot and finished attempts are
  skipped.
- **Timing:** with all three models and the defaults, expect about 4 days on this laptop.
  - A one-answer reply takes 3–25 minutes.
  - A tool session takes 2–80 minutes.
  - qwen4's man-or-boy sessions are the slowest.

The single steps are plain scripts if you want to drive them yourself:

```bash
python3 scripts/check_references.py                                    # reference solutions pass?
python3 scripts/harness.py --run-id R --models qwen4:35b-a3b --conds C_spec_full --samples 3 \
    --num-predict 32768 --ctx-notes 49152 --ctx-spec 65536             # one-answer conditions A-D
python3 scripts/agent_harness.py --run-id R2 --models qwen4:35b-a3b --conds F_agent_spec --samples 2
python3 scripts/disguise.py build && python3 scripts/test_disguise.py # Tarn texts + offline check
python3 scripts/run_disguised.py agent --run-id R3 --models qwen4:35b-a3b --conds F_tarn --samples 4
python3 scripts/summarize.py R; python3 scripts/agent_stats.py R2; python3 scripts/hardcode_check.py R
python3 scripts/build_report.py --oneshot R --agent R2 --tarn R3 --out report-R
```

## Configuring Ollama: the context window

The one setting that silently ruins results is the **context window** (`num_ctx`).

- **The prompt is large.** With the full Revised Report it is about 20,500 tokens. The model then needs room for
  its reasoning and the answer: up to 32,768 tokens in one-answer mode, and more in tool mode, where the
  conversation grows with every call.
- **If `num_ctx` is too small, Ollama does not fail. It drops the front of the prompt** and keeps about half the
  window, so the model never sees most of the report. The only sign is `prompt_eval_count` in the response.
  The harness stores it as `prompt_tokens`; check it against the expected prompt size.
- **The harness therefore sets `num_ctx` on every request** (`options.num_ctx` in `/api/chat`), and does not
  rely on the server default:

  | Mode | Notes only | With the report | `num_predict` |
  |---|---|---|---|
  | One answer, repair (A–D, C-Tarn) | 49,152 | 65,536 | 32,768 per reply |
  | Tool (E, F, F-Tarn) | 65,536 | 81,920 | 20,480 per turn |

  The tool harness also stops a session early ("the conversation is getting too long") before it would
  overflow the window.
- **A sensible server default is still worth setting**, for interactive use and other clients:

  ```bash
  sudo systemctl edit ollama
  #   [Service]
  #   Environment="OLLAMA_CONTEXT_LENGTH=32768"
  sudo systemctl restart ollama
  curl -s localhost:11434/api/show -d '{"model":"qwen4:35b-a3b"}' | head -c 300   # model is known
  ```

- **Memory:** the context's KV cache grows with `num_ctx`, so a big window pushes layers to the CPU.
  - `ollama ps` shows the split. qwen4 at 65k ran at 76% CPU / 24% GPU, 18 GB.
  - That is acceptable for a mixture-of-experts model with 3B active parameters. A dense 30B model would be
    much slower.
- **Reloads:** changing `num_ctx` (or the model) makes Ollama reload the model, which takes from seconds to a
  minute or two.
  - The scripts run one model with one condition at a time, and never two models at once on the GPU.
  - Requests send `keep_alive: 30m`, so the model stays loaded between attempts.
- **Reasoning budget:** the requests send `think: true`. Reasoning counts against `num_predict`.
  - 16k tokens was too little: gpt-oss spent all of it thinking about T2 and never answered. 32k fixed most
    cases.
  - qwen4 still runs out on man-or-boy, and in Tarn.

## Keeping a multi-day run alive

- **Stop the machine from sleeping** for the duration:

  ```bash
  sudo systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target
  # afterwards: sudo systemctl unmask sleep.target suspend.target hibernate.target hybrid-sleep.target
  ```

  Logging out of the desktop leaves the GDM login screen, which by default suspends after 15 idle minutes.
  To keep the screen blanking but not the suspend, set `sleep-inactive-ac-type='nothing'` in
  `/etc/gdm3/greeter.dconf-defaults`.
- **After a suspend, CUDA can break.** `cuInit` returns 999, and Ollama silently falls back to the CPU and
  becomes very slow. The fix:

  ```bash
  sudo systemctl stop ollama; sudo rmmod nvidia_uvm && sudo modprobe nvidia_uvm; sudo systemctl start ollama
  ```

- **Logs:** run the long jobs in tmux and write logs to `logs/`. The report's per-cell `log.txt` files are
  extracted from those logs.

## Building the report

```bash
python3 scripts/build_report.py            # report/ + the front page README.md, from pilot1, agent1, disguise1
```

- **The front page** is the project's `README.md`, generated from `report/_src/README.md` with its links
  pointed into `report/`. Edit the template, not `README.md`. (`run_all.sh` builds with `--out report-NAME`;
  there the front page is `report-NAME/README.md`.)
- **Generated:** everything under `report/` except `_src/` and the hand-written pages: `method.md`,
  `findings.md`, `how-to-run.md`, `code-and-data.md` and `run_all.sh`.
- **Hand-written, in `report/_src/`:**
  - `README.md`: the front page template;
  - `reviews/`: the code reviews;
  - `models/`: notes per model;
  - `cells.json`: verdict and best-program overrides.
- **Rerunning** is safe and takes a few seconds. Do it whenever a run has progressed.
