# gpt-oss 20B

[Report](../../README.md)

**Model:** gpt-oss:latest = gpt-oss 20B; 20.9B parameters, MXFP4, 13 GB; thinking (default medium).

**In short:** writes Pascal with ALGOL keywords, and doesn't learn its way out of it. 3 correct programs out of 64.

- **Notes only (A):** the programs are Pascal in disguise: `end.` at the end, `var` declarations, typed parameters
  `(x: integer)`, `for i := 1 to n`, `mod`. 0 of 12 compile.
- **With the report (B, C):** the accent drops from 3.7 to about 1 foreign construct per program, but it still
  averages more than 20 MARST errors per program. The usual ones are declarations after statements, parameters
  without specifications, a title or `program` line before `begin`, and underscores in names.
- **With the compiler tool (E, F):** in E it used all 15 calls in every attempt, mostly probing syntax it had
  invented. Once (F, T1) it had a correct program in its last test, then "polished" it into one that no longer
  compiled.
- **Its correct programs:**
  - T4 in B, one answer: `own` state, a procedure parameter, and modulo by integer division, all right;
  - T3 in D, after one repair;
  - T3 in F.

## Correct programs per task and condition

| Task | Verdict | A | B | C | D | E | F |
|---|---|---|---|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/gpt-oss/README.md) | Complete failure | 0/3 | 0/3 | 0/3 | 0/3 | 0/2 | 0/2 |
| [T2 Man or boy](../T2-man-or-boy/gpt-oss/README.md) | Complete failure | 0/3 | 0/3 | 0/3 | 0/3 | 0/2 | 0/2 |
| [T3 N-queens](../T3-n-queens/gpt-oss/README.md) | Rarely | 0/3 | 0/3 | 0/3 | 1/3 | 0/2 | 1/2 |
| [T4 own + sort](../T4-own-and-sort/gpt-oss/README.md) | Lucky once | 0/3 | 1/3 | 0/3 | 0/3 | 0/2 | 0/2 |

Conditions: **A** implementation notes only; **B** Revised Report without its examples + notes; **C** full Revised Report + notes; **D** as C, plus up to 3 repair rounds that show the compiler/runtime messages; **E** notes + a compile_and_run tool (up to 15 calls); **F** full Revised Report + notes + the tool.

## What goes wrong (all 313 programs it wrote, including tool-call tests and repairs)

| MARST error kind | Errors |
|---|---|
| identifiers used without a declaration in scope | 1011 |
| the text does not start with `begin` (a `program` header, a title or prose before it) | 753 |
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 736 |
| characters MARST does not accept (e.g. `_` in names, `{ }`) | 715 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 626 |
| declarations after statements (in ALGOL 60 a block's declarations come first) | 423 |
| the same name declared twice in one block | 90 |
| text after the final `end` (a second program or a stray `;`) | 79 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 66 |
| number syntax (exponent written `e`, or `.5` style constants) | 52 |

| Borrowed from other languages | Programs |
|---|---|
| Pascal `end.` | 174 |
| underscores in identifiers | 47 |
| Pascal typed parameters `(x: integer)` | 33 |
| Pascal `for … to …` loops | 17 |
| Pascal `array … of` | 16 |
| `end if` / `end for` closers | 14 |
| `mod` / `div` operators | 13 |
| C comments `//` `/* */` | 11 |
| Pascal result type `): integer;` | 10 |
| Pascal `var` declarations | 9 |
