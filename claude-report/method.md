# Method

[Report](README.md) · [Original method](../report/method.md)

The prompts for ALGOL and Tarn are the original's, byte for byte. Tasks T1–T4, conditions, compiler (GNU MARST 2.8 and gcc), scoring and the check
for hard-coded answers are also the same. The differences are listed below.

## Models and settings

| | Original | Here |
|---|---|---|
| Models | gpt-oss 20B, flint-1.1, qwen4 35B-A3B | `claude-opus-5-5`, `claude-sonnet-5-5`, `claude-haiku-5-5` |
| Run with | Ollama on a laptop | Claude Code 2.1.353 in print mode |
| Reasoning | on, model default | on, effort `medium` |
| Output limit per reply | 32k tokens (20k in tool turns) | 32k tokens, **but a cut reply is continued automatically**, up to 131k tokens in all; then it counts as no program |
| Context | 65k–82k tokens | up to 1M tokens |
| Seeds | one per sample | not available |
| System prompt | none | `Do what the user asks.`, plus a few lines that Claude Code adds (date, platform, account e-mail) |
| Reasoning text | complete | a summary only |

**Isolation:** the models ran in an empty folder without files, memory, settings or tools. In E and F they had the `compile_and_run`
tool and nothing else. The raw logs, which are not published, confirm this for every attempt, except that the tool was missing in three
([below](#what-was-redone-or-left-out)).

**Smaller differences in the harness:**
- **After 15 tool calls** the original removes the tool. Here it stays visible, but answers that the limit is reached. Refused calls are shown on the attempt pages.
- **Time limit:** 40 minutes per attempt instead of 75 in the tool conditions. No counted attempt reached it.
- **Running a program:** the original's memory and file limits for tool runs also apply to one-answer programs, and output stops at 5 MB.
- **Tool name:** Claude Code shows the tool as `mcp__lab__compile_and_run`, while the prompt says `compile_and_run`.
- **Earlier reasoning:** the original sends back only the latest turn's reasoning. What Claude Code sends isn't visible in the logs.

## Attempts

| Model | ALGOL, T1–T4 | Tarn | Velm, T1–T4 | Harder tasks H1–H4 |
|---|---|---|---|---|
| Opus 5.5 | A–D: 3 per task; E, F: 10 | C: 3; F: 4 | A, C, E, F: 5 | ALGOL C: 5; Velm C, F: 5, E: 3 |
| Sonnet 5.5 | A, C: 3 | C: 3 | C, E, F: 3 | ALGOL C: 3; Velm C, F: 3 |
| Haiku 5.5 | A, C: 3 | C: 3 | C, E, F: 3 | ALGOL C: 3; Velm C, F: 3 |

In total 523 attempts: 308 with Opus, 108 with Sonnet, 107 with Haiku.

## Velm

Velm looks like ALGOL 60 with invented keywords, but four rules differ. The [Velm report](../spec/velm/rr_full.txt) is the
Revised Report with the new words and rules. Each rule is stated once, in its normal place, with adapted examples.

| | ALGOL 60 | Velm |
|---|---|---|
| 1. Simple parameters | by name unless listed after `value` | by value unless listed after `vok` |
| 2. Arithmetic operators | usual ranks, left to right | all one rank, grouped from the right: `2*3+4` = 14, `10-3-2` = 9 |
| 3. Counting loop | includes the limit | excludes the limit |
| 4. Array upper bound | included | excluded |

Programs are translated to ALGOL 60 by [`velm.py`](../scripts/claude/velm.py) and then compiled as usual. Compiler messages are
translated back, and don't name ALGOL or MARST.

**Checks before the runs:**
- The [reference solutions](../tasks/reference/velm/) pass all 8 tasks.
- [Programs written by ALGOL habit](velm-checks/habit/) fail all 8.
- For H1–H4, [programs that break only one of the four rules](velm-checks/one-rule-broken/) also fail, 16 of 16. This was not done for T1–T4.

## Harder tasks

Prompts are in [`tasks/H1.json`](../tasks/H1.json) to `H4.json`. Expected values come from separate [Python solutions](../tasks/solutions/), and the
ALGOL and Velm references agree with them.

| Task | What it needs |
|---|---|
| [H1](H1-stack-machine/README.md) | an interpreter for a small stack machine, running given programs |
| [H2](H2-modular-algebra/README.md) | matrices and polynomials with modular arithmetic |
| [H3](H3-side-effects/README.md) | parameters called by name, with side effects |
| [H4](H4-shortest-paths/README.md) | shortest paths with a heap |

## Extra checks

- **Unset variables:** the 441 programs that had passed at that point were run again with memory filled with junk values. All passed again, and a
  program with a known unset variable failed, as it should.
- **Hard-coded answers:** none of the 523. The original check knows only T1–T4, so it was extended to H1–H4 for these pages.
- **One answer per model:** the logs confirm that only the intended model answered in each run.

## What was redone or left out

- **In three tool attempts the tool failed to start:** Opus, F-Velm, H4, samples 2 and 4 (both correct anyway), and Haiku, E-Velm, T4, sample 2 (failed).
  The connection to the compiling machine failed, so the models answered without testing. This was found after the runs. They are counted and marked with †.
- **One attempt was interrupted and repeated** (Opus, F-Velm, H2, sample 1), when the first trial run was replaced by the full run. The
  interrupted one had already printed the right values.
- **One attempt was stopped and isn't counted** (Haiku, F-Velm, H2, sample 1). It was unfinished after 24 minutes.
- **Trial runs aren't counted:** a few attempts on a small test task, to check the set-up.
- **Samples were added in steps:** a first trial with one sample per cell, then the rest. Trial attempts are counted.

## What can't be repeated exactly

There are no seeds, so a rerun gives different programs. The models and Claude Code can also change over time: the logs name `claude-opus-5-5`,
`claude-sonnet-5-5`, `claude-haiku-5-5` and version 2.1.353. The prompts, the checks and these pages can be rebuilt exactly.

## Cost

| Model | Attempts | Output tokens | Model time | At API list price |
|---|---|---|---|---|
| Opus 5.5 | 308 | 843,974 | 2.1 h | $32.07 |
| Sonnet 5.5 | 108 | 324,910 | 0.7 h | $7.31 |
| Haiku 5.5 | 107 | 2,309,669 | 2.9 h | $1.63 |
| **All** | **523** | **3,478,553** | **5.6 h** | **$41.01** |

The runs were made with a Claude subscription, so the list price is only for comparison. Several attempts ran at the same time.
