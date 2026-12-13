# Findings

[Report](../README.md) · [Method](method.md)

The numbers behind the executive summary. "Correct" never includes hard-coded programs. Per-cell detail is
behind the links in the [matrix](../README.md#results).

## 1. One answer (A–C) and repair rounds (D)

Correct programs out of 12 (4 tasks × 3 samples):

| Model | A notes only | B report without examples | C full report | D full report + 3 repair rounds |
|---|---|---|---|---|
| gpt-oss 20B | 0 | 1 | 0 | 1 |
| flint-1.1 | 0 | 0 (+1 hard-coded) | 0 (+3 hard-coded) | 0 (+3 hard-coded) |
| qwen4 35B-A3B | 3 | 2 | 3 | 8 |

- **The report adds nothing measurable.** qwen4 scores the same with the notes alone as with the full
  report, and gpt-oss and flint stay near zero either way. What decides is what the model already knows.
- **The report does change how the code looks.** The table below counts constructs borrowed from other
  languages (`var`, `for … to`, `end.`, typed parameters, `mod`, …) per final program, and MARST errors per
  program:

  | | A | B | C | D |
  |---|---|---|---|---|
  | gpt-oss: foreign constructs / MARST errors | 3.7 / 45 | 1.5 / 23 | 0.9 / 24 | 1.2 / 22 |
  | flint: foreign constructs / MARST errors | 1.5 / 29 | 0.4 / 14 | 0.3 / 9 | 0.0 / 10 |
  | qwen4: foreign constructs / MARST errors | 0.4 / 5.6 | 0.0 / 3.0 | 0.0 / 1.3 | 0.0 / 0.5 |

  gpt-oss without the report writes Pascal with ALGOL keywords: `var` declarations, `for i := 1 to n`,
  `end.`, `(x: integer)` parameters. With the report most of that goes, but a dozen or more errors per program
  remain. These are declarations after statements, unspecified parameters and a missing `begin`.
- **Running out of tokens is a major failure.** 38 replies in A–D used the whole 32k budget for reasoning and
  contained no program. qwen4 does this on every man-or-boy attempt: it tries to trace the recursion by hand.
- **Repair rounds help qwen4 (3 → 8 of 12), but partly for a dull reason.** Two of the T1 passes came after a
  first reply that was empty because the budget ran out; the repair round is just a second budget. For gpt-oss
  and flint the error counts bounce from round to round without converging (`scripts/trajectories.py`).

## 2. With a compiler tool (E, F)

| Model | E notes + tool | F report + tool | Mean tool calls E / F | Median time E / F |
|---|---|---|---|---|
| gpt-oss 20B | 0/8 | 1/8 | 15.0 / 12.9 | 12 / 25 min |
| flint-1.1 | 0/8 | 1/8 | 12.0 / 12.6 | 10 / 28 min |
| qwen4 35B-A3B | **32/40** | **31/40** | 6.7 / 7.5 | 10 / 14 min |

- **qwen4 per task with the tool** (E and F together):
  - T1: 20/20;
  - T2: 7/20;
  - T3: 19/20;
  - T4: 17/20.
- **The notes are enough once there is a compiler.** E vs F for qwen4 is 32/40 vs 31/40 (Fisher exact
  p ≈ 1). A first run with 2 samples per task suggested 5/8 vs 7/8; with 10 samples the difference vanished.
  With the full report, qwen4 even needs slightly more calls and more time.
- **gpt-oss and flint use up their calls without converging.**
  - gpt-oss in E used all 15 calls in every attempt, mostly to probe syntax it had invented.
  - Each model got one correct program in F: gpt-oss on T3, flint on T1.
- **A "lost" program:** gpt-oss (F, T1, sample 1) had a correct program in its last test run, then
  "polished" it for the final answer, adding `!---` comment lines, and the final no longer compiled.

## 3. Man or boy: the semantic wall

T2 is the only task whose result depends on the exact rules of call by name: which activation's `k` a call
of `B` decrements, and when each parameter expression is evaluated.

- **A–D:** 0 of 36 across all models. In A–C, qwen4 never got as far as writing a program: every one of its
  9 replies ran out of tokens while it traced the calls by hand.
- **With the tool:** qwen4 7 of 20.
  - The correct programs have Knuth's structure: `value k`, a local parameterless `B`, and `x1..x5` as integer
    name parameters. Some are textbook-clean ([best](T2-man-or-boy/qwen4/README.md)).
  - One (E, sample 3) is different. After six failed attempts in Knuth's form, which kept a stray label `B:` that
    hid the procedure `B`, the model gave up on call by name and simulated it: one array row per activation, a
    flag per argument saying "plain value" or "call B", and an explicit stack. It is correct, and it avoids
    exactly the feature the task is about.
- **How the failures look:**
  - wrong numbers, from `k` not called by value or from array simulations that get the sharing wrong;
  - runtime crashes from runaway recursion;
  - calls with the wrong number of arguments;
  - the end-comment trap: text after `end` is a comment up to the next `;`, `end` or `else`.
- **The wrong programs get the first values right.** They go wrong somewhere between k = 2 and k = 6, where
  the delayed evaluation of the arguments starts to matter.

## 4. Hard-coding

- **flint "solved" n-queens 11 times** by printing the well-known counts:
  - in A–D, 7 programs with no loop at all;
  - with the tool, 3 more with no loop, and 1 that stores the 10 answers in an array and prints them in a loop.
- **The detector was tightened for the second kind** (2026-12-12): every expected value present as a literal now
  counts as hard-coded.
- **flint answered T2 twice in A by printing 11 constants.** The first four values were worked out by hand and
  right; the rest were guessed and wrong, because T2's start values are unusual. This is why the tasks avoid
  well-known answers where possible.

## 5. Disguised language (Tarn)

qwen4 only, since it is the model that knows ALGOL.

| | Plain ALGOL | Tarn |
|---|---|---|
| One answer, full report (C) | 3/12 correct; 6 of 12 ran out of tokens | **0/12 correct; 10 of 12 ran out of tokens** |
| With the tool (F) | 31/40 (T1 10, T2 4, T3 9, T4 8 of 10) | **6/16** (T1 2, T2 1, T3 2, T4 1 of 4) |

- **It recognises the language anyway.**
  - In 7 of 12 one-answer reasoning traces it names ALGOL: "Tarn — an ALGOL 60 report variant", "this is
    standard ALGOL 60 name substitution", "like ALGOL 60 own variables".
  - It also invents a history for Tarn: "the Norwegian/NELIACK ALGOL 60 report", "designed by C.A.R. Hoare?".
- **It does not fall back on ALGOL words.** The programs it wrote contain no leaked ALGOL keywords. It writes
  real Tarn.
- **But it pays for the translation.** On n-queens, plain ALGOL sometimes needed only 5–14k tokens; in Tarn
  all three attempts ran past 32k. The two Tarn programs that were finished failed on ordinary errors (an
  undeclared name; a declaration in the wrong place; and `%`, which is integer division, used as if it were
  modulo).
- **With the tool it gets part of the way back: 6 of 16 (38%) against 31 of 40 (78%) in plain ALGOL**
  (Fisher's exact test p ≈ 0.01). The passes cover every task, including one man or boy.
- **In Tarn the wall is syntax again.**
  - None of the 10 failed sessions ever printed the right numbers, in any test run. 9 handed in a program
    that does not compile, 1 a program that crashes, and all 10 used all 15 calls.
  - The passing sessions stopped by themselves after 2–12 calls.
  - The most common compiler errors (first error per call): a missing `;` after a procedure declaration
    (25 calls), a declaration in the wrong place (13), a formal parameter not specified (12), a missing `eki`
    (11).
  - In plain ALGOL the failures with the tool were mostly man or boy, a semantic problem.
- **It can learn from the compiler.** The one T4 pass wrote `%` as if it were C's remainder, got 40 zeros,
  tested `%` with small probe programs, found it is integer division, and built its own `mod`
  ([review](T4-own-and-sort/qwen4-tarn/README.md)).
- **The report's typography leaks into code.** The report prints keywords in bold, and 10 of the 202
  programs sent to the tool copied the markup (`**eki**`). MARST reads `**` as exponentiation.
- **So renaming the vocabulary is not a clean "unknown language" control.** The grammar and the report's
  structure are enough to identify ALGOL 60, and from there the model uses what it knows. What Tarn does
  measure is the cost of working through an unfamiliar surface: with the tool, about half the success rate.

## 6. Smaller observations

- **Idioms appear only when the model knows the language.**
  - Jensen's device, `value` parts, `own` state and Boolean arrays for n-queens appear in qwen4's programs
    even with notes only (A).
  - gpt-oss and flint, given the full report, mostly write procedures with procedure parameters or plain loops.
- **The notes have one gap.** gpt-oss's first T3 answer in D used `for positions[col] := …`, which the Revised
  Report's grammar allows. MARST refuses it, and the notes don't say so.
- **Speed:**
  - gpt-oss generates about 33 tokens/s.
  - qwen4 at 65k context runs mostly on the CPU (76% CPU / 24% GPU, 18 GB) and is still quick, since only 3B
    parameters are active per token.
  - A one-answer reply takes 3–25 minutes; a tool session 2–80 minutes.
