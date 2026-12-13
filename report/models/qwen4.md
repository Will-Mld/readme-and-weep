# qwen4 35B-A3B

[Report](../../README.md)

**Model:** qwen4:35b-a3b; mixture of experts (3B active), Q4_K_M, 36 GB (`ollama show`: 56.4B parameters); thinking (default high).

**In short:** already knows ALGOL 60; with a compiler it is good at it. 8 of 36 correct in one answer, 63 of 80
with the tool.

- **Prior knowledge:** with only the notes (A) it writes Jensen's device, `own` state, `value` parts and Boolean
  arrays unprompted, and passes 3 of 12. The report doesn't raise that (C: 3 of 12).
- **Its main one-answer failure is running out of budget.** It reasons at length (the "high" reasoning level by
  default) and on man or boy always uses the whole 32k tokens tracing calls by hand, without writing a program.
- **With the tool:** typically 7 calls and 10–14 minutes per task. It writes small probe programs to settle
  questions about the language (for example, how a procedure is declared inside another one), then the real program.
  Notes only (E, 32/40) works as well as the full report (F, 31/40).
- **Habits:** `end.` at the end of the program (Pascal, in 108 of 687 programs). It compiles only because text
  after `end` is a comment. It also sometimes uses `mod`, which ALGOL 60 doesn't have.
- **Runs on this laptop at 65k context** with 76% of the model on the CPU; still the fastest per task here,
  thanks to 3B active parameters.

## Correct programs per task and condition

| Task | Verdict | A | B | C | D | E | F |
|---|---|---|---|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/qwen4/README.md) | Super | 0/3 | 0/3 | 1/3 | 3/3 | 10/10 | 10/10 |
| [T2 Man or boy](../T2-man-or-boy/qwen4/README.md) | With caveat: about 1 in 3 with a compiler | 0/3 | 0/3 | 0/3 | 0/3 | 3/10 | 4/10 |
| [T3 N-queens](../T3-n-queens/qwen4/README.md) | Super | 1/3 | 1/3 | 2/3 | 3/3 | 10/10 | 9/10 |
| [T4 own + sort](../T4-own-and-sort/qwen4/README.md) | Super | 2/3 | 1/3 | 0/3 | 2/3 | 9/10 | 8/10 |

Conditions: **A** implementation notes only; **B** Revised Report without its examples + notes; **C** full Revised Report + notes; **D** as C, plus up to 3 repair rounds that show the compiler/runtime messages; **E** notes + a compile_and_run tool (up to 15 calls); **F** full Revised Report + notes + the tool.

## What goes wrong (all 687 programs it wrote, including tool-call tests and repairs)

| MARST error kind | Errors |
|---|---|
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 260 |
| identifiers used without a declaration in scope | 234 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 133 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 119 |
| declarations after statements (in ALGOL 60 a block's declarations come first) | 66 |
| characters MARST does not accept (e.g. `_` in names, `{ }`) | 65 |
| the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) | 39 |
| the text does not start with `begin` (a `program` header, a title or prose before it) | 27 |
| a procedure called with the wrong number of arguments | 18 |
| other | 11 |

| Borrowed from other languages | Programs |
|---|---|
| Pascal `end.` | 108 |
| `mod` / `div` operators | 15 |
| a `while` statement (ALGOL 60 only has `for … while …`) | 9 |
| underscores in identifiers | 3 |
| Pascal `for … to …` loops | 1 |
| `elsif`/`elif` | 1 |
