# The same experiment with larger models: Claude Opus, Sonnet and Haiku 5.5

[Original experiment](../README.md) · [Findings](findings.md) · [Method](method.md) · [Weak points of both set-ups](review.md) ·
[Intervals per condition](tables.md) · [How to run it](how-to-run.md) · [All attempts (CSV)](data/attempts.csv) · [All failures (CSV)](data/failures.csv)

A follow-up to the [original experiment](../README.md), run on 19 December 2026. It is not by the original author. Its README asks what a larger,
commercial model would do, and what happens with a language that the model doesn't know.

1. **The original test, repeated** with Opus 5.5: same prompts, tasks, checks and number of attempts as for qwen4.
2. **Velm, a language with changed rules.** Opus already knows ALGOL 60, so the original test can't show whether it learns
   from a spec. Velm has new keywords *and* four changed rules, for example `2*3+4` is 14. Programs written by ALGOL habit fail.
3. **Four harder tasks**, up to about 200 lines.

## Short answer

| | qwen4 (original) | Opus 5.5 |
|---|---|---|
| ALGOL 60, one answer, no compiler (A–C) | 8/36 | **36/36** |
| ALGOL 60 with repair rounds or the compiler tool (D–F) | 71/92 | **92/92** |
| Tarn (renamed keywords) | 6/28 | **28/28** |
| Velm, notes only, one answer | not run | 1/20 |
| **Velm, spec, one answer, no compiler** | not run | **19/20** |
| **Velm, spec, one answer, harder tasks** | not run | **20/20** |

This compares two very different set-ups: qwen4 ran on a laptop and lost many answers to its output limit. Opus ran on Anthropic's servers.

- **With the spec alone, Opus wrote correct programs in a language with changed rules: 39 of 40.** The one miss is a correct
  program that hit a bug in the ALGOL compiler.
- **A spec helped when it told the model something it didn't know.** Opus on plain ALGOL needed no spec.
- **A compiler helped in two ways:** weaker models repaired their mistakes, and Opus worked out most of Velm's rules by trial, without
  the spec (16 of 20). This test can't separate the feedback from the extra attempts.
- **What this doesn't show:** Velm keeps ALGOL's structure, so it isn't a completely new language. 15 of the 40 attempts were on
  tasks that hardly test the changed operator rule. Notes only is nearly impossible by design, because the notes don't explain the new words.
  Samples are small. See [weak points](review.md).

## Results

Each cell shows correct programs out of attempts per condition. Click a cell for its programs, prompts, compiler messages and
every attempt. Conditions: **A** notes only, **B** spec without examples, **C** full spec, **D** repair rounds, **E** notes + compiler
tool, **F** spec + compiler tool. For Velm, A and E are controls without the spec, so the verdict counts only C and F.
**†** In one or two of these attempts the compiler tool [failed to start](method.md#what-was-redone-or-left-out).

### ALGOL 60

| Task | Opus 5.5 | Sonnet 5.5 | Haiku 5.5 |
|---|---|---|---|
| [T1 Jensen sum](T1-jensen-sum/README.md) | [**All correct**](T1-jensen-sum/opus-5.5/README.md)<br><sub>A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10</sub> | [**All correct**](T1-jensen-sum/sonnet-5.5/README.md)<br><sub>A 3/3 · C 3/3</sub> | [**Mostly correct**](T1-jensen-sum/haiku-5.5/README.md)<br><sub>A 3/3 · C 2/3</sub> |
| [T2 Man or boy](T2-man-or-boy/README.md) | [**All correct**](T2-man-or-boy/opus-5.5/README.md)<br><sub>A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10</sub> | [**All correct**](T2-man-or-boy/sonnet-5.5/README.md)<br><sub>A 3/3 · C 3/3</sub> | [**All correct**](T2-man-or-boy/haiku-5.5/README.md)<br><sub>A 3/3 · C 3/3</sub> |
| [T3 N-queens](T3-n-queens/README.md) | [**All correct**](T3-n-queens/opus-5.5/README.md)<br><sub>A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10</sub> | [**All correct**](T3-n-queens/sonnet-5.5/README.md)<br><sub>A 3/3 · C 3/3</sub> | [**Mixed**](T3-n-queens/haiku-5.5/README.md)<br><sub>A 1/3 · C 3/3</sub> |
| [T4 own + sort](T4-own-and-sort/README.md) | [**All correct**](T4-own-and-sort/opus-5.5/README.md)<br><sub>A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10</sub> | [**All correct**](T4-own-and-sort/sonnet-5.5/README.md)<br><sub>A 3/3 · C 3/3</sub> | [**Mixed**](T4-own-and-sort/haiku-5.5/README.md)<br><sub>A 1/3 · C 2/3</sub> |
| [H1 Stack machine](H1-stack-machine/README.md) | [**All correct**](H1-stack-machine/opus-5.5/README.md)<br><sub>C 5/5</sub> | [**All correct**](H1-stack-machine/sonnet-5.5/README.md)<br><sub>C 3/3</sub> | [**All correct**](H1-stack-machine/haiku-5.5/README.md)<br><sub>C 3/3</sub> |
| [H2 Modular algebra](H2-modular-algebra/README.md) | [**All correct**](H2-modular-algebra/opus-5.5/README.md)<br><sub>C 5/5</sub> | [**All correct**](H2-modular-algebra/sonnet-5.5/README.md)<br><sub>C 3/3</sub> | [**None correct**](H2-modular-algebra/haiku-5.5/README.md)<br><sub>C 0/3</sub> |
| [H3 By-name side effects](H3-side-effects/README.md) | [**All correct**](H3-side-effects/opus-5.5/README.md)<br><sub>C 5/5</sub> | [**All correct**](H3-side-effects/sonnet-5.5/README.md)<br><sub>C 3/3</sub> | [**Mixed**](H3-side-effects/haiku-5.5/README.md)<br><sub>C 2/3</sub> |
| [H4 Shortest paths](H4-shortest-paths/README.md) | [**All correct**](H4-shortest-paths/opus-5.5/README.md)<br><sub>C 5/5</sub> | [**All correct**](H4-shortest-paths/sonnet-5.5/README.md)<br><sub>C 3/3</sub> | [**Mixed**](H4-shortest-paths/haiku-5.5/README.md)<br><sub>C 2/3</sub> |

### Tarn

| Task | Opus 5.5 | Sonnet 5.5 | Haiku 5.5 |
|---|---|---|---|
| [T1 Jensen sum](T1-jensen-sum/README.md) | [**All correct**](T1-jensen-sum/opus-5.5-tarn/README.md)<br><sub>C-Tarn 3/3 · F-Tarn 4/4</sub> | [**All correct**](T1-jensen-sum/sonnet-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> | [**All correct**](T1-jensen-sum/haiku-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> |
| [T2 Man or boy](T2-man-or-boy/README.md) | [**All correct**](T2-man-or-boy/opus-5.5-tarn/README.md)<br><sub>C-Tarn 3/3 · F-Tarn 4/4</sub> | [**All correct**](T2-man-or-boy/sonnet-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> | [**Mostly wrong**](T2-man-or-boy/haiku-5.5-tarn/README.md)<br><sub>C-Tarn 1/3</sub> |
| [T3 N-queens](T3-n-queens/README.md) | [**All correct**](T3-n-queens/opus-5.5-tarn/README.md)<br><sub>C-Tarn 3/3 · F-Tarn 4/4</sub> | [**All correct**](T3-n-queens/sonnet-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> | [**All correct**](T3-n-queens/haiku-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> |
| [T4 own + sort](T4-own-and-sort/README.md) | [**All correct**](T4-own-and-sort/opus-5.5-tarn/README.md)<br><sub>C-Tarn 3/3 · F-Tarn 4/4</sub> | [**All correct**](T4-own-and-sort/sonnet-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> | [**All correct**](T4-own-and-sort/haiku-5.5-tarn/README.md)<br><sub>C-Tarn 3/3</sub> |

### Velm

| Task | Opus 5.5 | Sonnet 5.5 | Haiku 5.5 |
|---|---|---|---|
| [T1 Jensen sum](T1-jensen-sum/README.md) | [**With the report: mostly correct**](T1-jensen-sum/opus-5.5-velm/README.md)<br><sub>A-Velm 0/5 · C-Velm 4/5 · E-Velm 2/5 · F-Velm 5/5</sub> | [**With the report: all correct**](T1-jensen-sum/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3</sub> | [**With the report: all correct**](T1-jensen-sum/haiku-5.5-velm/README.md)<br><sub>C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3</sub> |
| [T2 Man or boy](T2-man-or-boy/README.md) | [**With the report: all correct**](T2-man-or-boy/opus-5.5-velm/README.md)<br><sub>A-Velm 0/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5</sub> | [**With the report: all correct**](T2-man-or-boy/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3</sub> | [**With the report: mostly correct**](T2-man-or-boy/haiku-5.5-velm/README.md)<br><sub>C-Velm 3/3 · E-Velm 0/3 · F-Velm 2/3</sub> |
| [T3 N-queens](T3-n-queens/README.md) | [**With the report: all correct**](T3-n-queens/opus-5.5-velm/README.md)<br><sub>A-Velm 1/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5</sub> | [**With the report: all correct**](T3-n-queens/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3</sub> | [**With the report: mixed**](T3-n-queens/haiku-5.5-velm/README.md)<br><sub>C-Velm 1/3 · E-Velm 0/3 · F-Velm 3/3</sub> |
| [T4 own + sort](T4-own-and-sort/README.md) | [**With the report: all correct**](T4-own-and-sort/opus-5.5-velm/README.md)<br><sub>A-Velm 0/5 · C-Velm 5/5 · E-Velm 4/5 · F-Velm 5/5</sub> | [**With the report: mostly correct**](T4-own-and-sort/sonnet-5.5-velm/README.md)<br><sub>C-Velm 2/3 · E-Velm 0/3 · F-Velm 3/3</sub> | [**With the report: mixed**](T4-own-and-sort/haiku-5.5-velm/README.md)<br><sub>C-Velm 0/3 · E-Velm 0/3 † · F-Velm 3/3</sub> |
| [H1 Stack machine](H1-stack-machine/README.md) | [**With the report: all correct**](H1-stack-machine/opus-5.5-velm/README.md)<br><sub>C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5</sub> | [**With the report: all correct**](H1-stack-machine/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · F-Velm 3/3</sub> | [**With the report: mixed**](H1-stack-machine/haiku-5.5-velm/README.md)<br><sub>C-Velm 2/3 · F-Velm 2/3</sub> |
| [H2 Modular algebra](H2-modular-algebra/README.md) | [**With the report: all correct**](H2-modular-algebra/opus-5.5-velm/README.md)<br><sub>C-Velm 5/5 · E-Velm 2/3 · F-Velm 5/5</sub> | [**With the report: all correct**](H2-modular-algebra/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · F-Velm 3/3</sub> | [**With the report: mixed**](H2-modular-algebra/haiku-5.5-velm/README.md)<br><sub>C-Velm 0/3 · F-Velm 2/2</sub> |
| [H3 By-name side effects](H3-side-effects/README.md) | [**With the report: all correct**](H3-side-effects/opus-5.5-velm/README.md)<br><sub>C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5</sub> | [**With the report: all correct**](H3-side-effects/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · F-Velm 3/3</sub> | [**With the report: mixed**](H3-side-effects/haiku-5.5-velm/README.md)<br><sub>C-Velm 0/3 · F-Velm 3/3</sub> |
| [H4 Shortest paths](H4-shortest-paths/README.md) | [**With the report: all correct**](H4-shortest-paths/opus-5.5-velm/README.md)<br><sub>C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5 †</sub> | [**With the report: all correct**](H4-shortest-paths/sonnet-5.5-velm/README.md)<br><sub>C-Velm 3/3 · F-Velm 3/3</sub> | [**With the report: mixed**](H4-shortest-paths/haiku-5.5-velm/README.md)<br><sub>C-Velm 1/3 · F-Velm 2/3</sub> |

## How to read the evidence

- Each attempt has its own page with the exact prompt, every program, every compiler answer and the output.
- **Reasoning:** Claude returns only a summary of its reasoning, so the traces are much shorter than those of the local models.
- **Not here:** hand-written code reviews of each best program, which the original has. Only the automatic quick reviews were made.
- Claude Opus 5.5 ran this follow-up and wrote these pages; Claude Sonnet 5.5 built Velm and the harder tasks. A program passes or
  fails only by being compiled and run.
