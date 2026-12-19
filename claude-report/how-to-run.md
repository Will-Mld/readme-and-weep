# How to run it

[Report](README.md) · [Method](method.md)

The scripts are the ones that were used, with local paths and machine names replaced by settings. Expect to adapt them to your machines.

| Script | What it does |
|---|---|
| [`run_claude.py`](../scripts/claude/run_claude.py) | runs the attempts with Claude Code; can be resumed |
| [`labsrv.py`](../scripts/claude/labsrv.py) | writes the prompts, offers the compiler as an MCP tool, and checks the answers with the original's own code |
| [`velm.py`](../scripts/claude/velm.py), [`velm_patch.py`](../scripts/claude/velm_patch.py) | the Velm translator, and the harness settings for Velm |
| [`build_velm_spec.py`](../scripts/claude/build_velm_spec.py) | builds the Velm report from the ALGOL report |
| [`import_runs.py`](../scripts/claude/import_runs.py) | brings the raw logs into the layout of `runs/` |
| [`build_report.py`](../scripts/claude/build_report.py) | builds these pages |

**Set-up that was used:** the models ran on one computer. Programs were compiled and run on a separate Linux machine over ssh, because
they come from a model and shouldn't run next to personal files.

**You need:** Claude Code (2.1.353 was used; it must know `--restricted`), Python 3.11 or later and ssh on your computer; Python 3, gcc and make on the compiling machine.

1. **Compiling machine**, with this repo cloned to `~/readme-and-weep/repo`:

   ```bash
   cd ~/readme-and-weep
   mkdir -p ~/projects/testai/downloads && bash repo/scripts/build_marst.sh     # builds into ~/projects/testai/tools/marst
   mkdir -p repo/tools repo/tasks/test lab && ln -s ~/projects/testai/tools/marst repo/tools/marst
   cp repo/tasks/H?.json repo/tasks/test/
   cp repo/scripts/claude/{labsrv.py,velm_patch.py} lab/
   cp -r repo velm-repo && mkdir velm-repo/velm && cp repo/scripts/claude/velm.py velm-repo/velm/
   ```
2. **Prompts**, on the same machine: `for f in algol tarn velm; do python3 lab/labsrv.py prompts $f prompts; done`. Copy `prompts/` to a
   working folder on your computer.
3. **Runs**, on your computer. `vm` is the name of the compiling machine in your ssh settings. Example for one batch:

   ```bash
   export LAB_DIR=~/lab LAB_SSH_SOCKET_TOOL=/tmp/lab-tool LAB_SSH_SOCKET_EVAL=/tmp/lab-eval
   for s in $LAB_SSH_SOCKET_TOOL $LAB_SSH_SOCKET_EVAL; do ssh -M -S $s -o ControlPersist=yes -fN vm; done
   python3 scripts/claude/run_claude.py velm A_velm,C_velm,E_velm,F_velm T1,T2,T3,T4 5 --model claude-opus-5-5
   ```

   Afterwards, check in each `stream.jsonl` of a tool attempt that the first lines list the tool. In three of ours it was missing.
4. **Pages:** copy `~/readme-and-weep/runs` from the compiling machine to a folder, then:

   ```bash
   python3 scripts/claude/import_runs.py ~/lab/runs COPIED_RUNS_FOLDER
   python3 scripts/claude/build_report.py
   ```

   `claude-report/data/failures.csv` holds the causes of failure, which were written by hand for our runs. New failures need a line there.

**Batches that were used** (the names are fixed in `import_runs.py`; the numbers are samples per task):

| Batch | Model | Tasks | Conditions |
|---|---|---|---|
| `pilot` | Opus | T1–T4 | A, B, C, D, C-Tarn: 3; F-Tarn: 4; E, F: 10 |
| `velm` | Opus | T1–T4 | A-Velm, C-Velm, E-Velm, F-Velm: 5 |
| `hard` | Opus | H1–H4 | C, C-Velm, F-Velm: 5; E-Velm: 3 |
| `sonnet`, `haiku` | Sonnet, Haiku | T1–T4 | A, C, C-Tarn, C-Velm, E-Velm, F-Velm: 3 |
| `hard-sonnet`, `hard-haiku` | Sonnet, Haiku | H1–H4 | C, C-Velm, F-Velm: 3 |

Raw logs (61 MB) are not in the repo, as in the original. These pages contain every program, compiler message, output and reasoning summary.
