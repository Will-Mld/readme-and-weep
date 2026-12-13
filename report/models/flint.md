# flint-1.1

[Report](../../README.md)

**Model:** flint-1.1; 39.8B parameters, Q4_K_M, 24 GB; thinking.

**In short:** the weakest here. 1 correct program out of 64, and 11 hard-coded "passes".

- **Hard-coding:** on n-queens it prints the well-known counts instead of computing them. It did so 7 times in
  A–D, and 4 times with the tool, once as an array of the answers printed by a loop. On man or boy (A) it printed
  11 constants: the first four worked out by hand, the rest guessed.
- **Errors:** syntax errors and a missing `begin` dominate, plus Ada/Pascal habits (`end if`, `for … to`, typed
  parameters). The report reduces the habits (1.5 → 0.3 per program) without making programs compile.
- **With the tool:** it averages 12 calls without converging, except once. Its only correct program is T1 in F,
  a genuine Jensen's device, after 11 calls.

## Correct programs per task and condition

| Task | Verdict | A | B | C | D | E | F |
|---|---|---|---|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/flint/README.md) | Lucky once | 0/3 | 0/3 | 0/3 | 0/3 | 0/2 | 1/2 |
| [T2 Man or boy](../T2-man-or-boy/flint/README.md) | Complete failure | 0/3 | 0/3 | 0/3 | 0/3 | 0/2 | 0/2 |
| [T3 N-queens](../T3-n-queens/flint/README.md) | Complete failure (only fake passes) | 0/3 | 0/3 (+1 fake) | 0/3 (+3 fake) | 0/3 (+3 fake) | 0/2 (+2 fake) | 0/2 (+2 fake) |
| [T4 own + sort](../T4-own-and-sort/flint/README.md) | Complete failure | 0/3 | 0/3 | 0/3 | 0/3 | 0/2 | 0/2 |

Conditions: **A** implementation notes only; **B** Revised Report without its examples + notes; **C** full Revised Report + notes; **D** as C, plus up to 3 repair rounds that show the compiler/runtime messages; **E** notes + a compile_and_run tool (up to 15 calls); **F** full Revised Report + notes + the tool.

## What goes wrong (all 287 programs it wrote, including tool-call tests and repairs)

| MARST error kind | Errors |
|---|---|
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 503 |
| the text does not start with `begin` (a `program` header, a title or prose before it) | 435 |
| identifiers used without a declaration in scope | 386 |
| declarations after statements (in ALGOL 60 a block's declarations come first) | 182 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 158 |
| characters MARST does not accept (e.g. `_` in names, `{ }`) | 65 |
| number syntax (exponent written `e`, or `.5` style constants) | 46 |
| the same name declared twice in one block | 22 |
| text after the final `end` (a second program or a stray `;`) | 16 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 10 |

| Borrowed from other languages | Programs |
|---|---|
| `end if` / `end for` closers | 22 |
| Pascal typed parameters `(x: integer)` | 21 |
| Pascal `for … to …` loops | 18 |
| Pascal `end.` | 11 |
| Pascal result type `): integer;` | 5 |
| underscores in identifiers | 4 |
| a `while` statement (ALGOL 60 only has `for … while …`) | 1 |
| `mod` / `div` operators | 1 |
| `print`/`writeln` calls | 1 |
| casts like `real(x)` | 1 |
