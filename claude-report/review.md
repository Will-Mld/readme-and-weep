# Weak points of both set-ups

[Report](README.md) · [Findings](findings.md)

Seven separate reviews (Claude Sonnet 5.5) looked at the two experiments, recounted the results and tested the scripts. Their main points were
then checked against the data.

## The original experiment

| Weak point | Evidence | Effect |
|---|---|---|
| The output limit counts as a failure | 14 of qwen4's 36 one-answer replies hit 32k tokens without a program. Of the 22 that contained one, 8 were right. In Tarn, 10 of 12 were cut off | The local models look weaker than they may be |
| "From the spec alone" also includes prior knowledge and the notes | The notes already list ALGOL's keywords, symbols and I/O. 36 of the 108 "spec alone" programs are condition A, which has no spec; with a spec it is 6 of 72 | The effect of the spec can't be isolated |
| Tarn renames words only | Symbols, structure and rules stay the same | A model that recognises ALGOL can translate word by word |
| The compiler also means more attempts | Up to 15 runs against one answer. The repair rounds (D) also reach 8/12 | Useful feedback and extra attempts can't be separated |
| Few samples | 3/12 against 3/12 doesn't prove that the spec has no effect | "Barely matters" is stronger than the data |
| The limit of 15 tool calls | 52 of 128 tool sessions used all 15 calls | Some failures are a question of budget |

The original already names the small samples, the prior knowledge and the limits of Tarn itself ([limitations](../report/method.md#limitations)).

**Worth keeping:** reference solutions, a check for hard-coded answers, every prompt and program published, a tool that never reveals the
expected values, and an open list of what was redone. This follow-up could reuse all of it.

## This follow-up

| Weak point | Evidence | Effect |
|---|---|---|
| Velm is not a new language | About 1,330 of 1,584 lines of its report are the same as in the ALGOL report, with the same section numbers. Opus named ALGOL in its reasoning summary in 3 of 20 one-answer attempts on T1–T4 | Shows learning of changed rules, not of an unknown language |
| T1–T3 barely test the operator rule | Only 1 of 129 passing ALGOL programs for T1–T3 has an expression that the rule would change. T4 and H1–H4 test it | Passing T1–T3 says little about rule 2 |
| Passes avoid the operator rule | None of the 184 passing Velm programs has an unbracketed expression that depends on the rule | Correct, but it shows that the models respect the rule, not that they use it |
| Hints in the no-spec conditions | The notes list the keywords in ALGOL's usual order, and some compiler messages use words such as "procedure" | Opus's 16/20 without the spec may be too high |
| The notes mention a missing text | Without the spec, Velm's notes still say "the report above". The ALGOL notes don't have this slip | Confusing in the no-spec conditions (A and E) |
| The tool failed to start three times | Opus F-Velm H4 samples 2 and 4, Haiku E-Velm T4 sample 2. Found after the runs | Without them: Opus 18/18 instead of 20/20, Haiku 0/11 instead of 0/12 |
| Longer replies than in the original | In 10 of the 107 Haiku attempts a reply hit 32k tokens and was continued; 3 of them passed. Opus and Sonnet never needed this | Favours Haiku slightly |
| Samples are similar to each other | 37 of 520 programs repeat another sample of the same cell, apart from spaces and line breaks | The intervals in the [tables](tables.md) look more certain than they are |
| Missing cells | Sonnet and Haiku: no notes-only Velm, no tool on ALGOL. No notes-only Tarn | Some comparisons exist for Opus only |
| Opus's limit was not found | It passed every harder task with the spec | How it fails is unknown |
| The model tested itself | Opus ran the follow-up and wrote the pages; it also helped to build the original | Pass or fail is decided by running the programs, but the choices of design are the model's |

## What would improve it most

1. A language with a really different structure, with the same four combinations: spec yes/no, compiler yes/no.
2. The same number of attempts without compiler feedback, to separate feedback from extra tries.
3. A higher output limit for the local models, to see how much of their result is a question of budget.
4. Removing or changing more and more of the spec, until Opus fails.
