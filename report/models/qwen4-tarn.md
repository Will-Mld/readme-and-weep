# qwen4 in Tarn

[Report](../../README.md)

**Model:** the same qwen4 model, but the language is disguised as "Tarn" (ALGOL 60 with renamed keywords).

**In short:** the same qwen4, with ALGOL 60 disguised as "Tarn" (every keyword and I/O name renamed, and the
report scrubbed of its history and every "ALGOL"). It tests whether the model learns from the text or recalls
ALGOL.

- **It recalls.** In 7 of 12 one-answer reasoning traces it identifies the language ("Tarn — an ALGOL 60 report
  variant", "standard ALGOL 60 name substitution"), and it makes up a history for it.
- **It writes Tarn, not ALGOL.** No ALGOL keyword leaked into its programs.
- **The translation costs it.** One answer (C-Tarn): 0 of 12, with 10 replies out of budget (plain ALGOL: 3 of
  12, 6 out of budget).
- **With the tool (F-Tarn):** 6 of 16 (T1 2, T2 1, T3 2, T4 1 of 4), against 31 of 40 in plain ALGOL.
  - **The failures are syntax:** none of the 10 failed sessions ever printed the right numbers, and all used
    the 15 calls. The passes stopped after 2–12 calls.
  - **One pass is man or boy,** in Knuth's original form.
  - **The T4 pass found out by testing** that `%` is integer division, not modulo, and built its own `mod`.

## Correct programs per task and condition

| Task | Verdict | C-Tarn | F-Tarn |
|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/qwen4-tarn/README.md) | With caveat: about 1 in 2 with a compiler | 0/3 | 2/4 |
| [T2 Man or boy](../T2-man-or-boy/qwen4-tarn/README.md) | Lucky once | 0/3 | 1/4 |
| [T3 N-queens](../T3-n-queens/qwen4-tarn/README.md) | With caveat: about 1 in 2 with a compiler | 0/3 | 2/4 |
| [T4 own + sort](../T4-own-and-sort/qwen4-tarn/README.md) | Lucky once | 0/3 | 1/4 |

Conditions: **C-Tarn** the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer; **F-Tarn** the Tarn report + notes + the tool.

## What goes wrong (all 204 programs it wrote, including tool-call tests and repairs)

| MARST error kind | Errors |
|---|---|
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 249 |
| identifiers used without a declaration in scope | 185 |
| the text does not start with `begin` (a `program` header, a title or prose before it) | 145 |
| declarations after statements (in ALGOL 60 a block's declarations come first) | 75 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 63 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 16 |
| characters MARST does not accept (e.g. `_` in names, `{ }`) | 7 |
| the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) | 5 |
| text after the final `end` (a second program or a stray `;`) | 2 |
| the same name declared twice in one block | 2 |

| Borrowed from other languages | Programs |
|---|---|
| `end if` / `end for` closers | 2 |
