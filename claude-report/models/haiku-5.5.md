# Haiku 5.5

[Report](../README.md)

**Model:** `claude-haiku-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | A | C |
|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/haiku-5.5/README.md) | 3/3 | 2/3 |
| [T2 Man or boy](../T2-man-or-boy/haiku-5.5/README.md) | 3/3 | 3/3 |
| [T3 N-queens](../T3-n-queens/haiku-5.5/README.md) | 1/3 | 3/3 |
| [T4 own + sort](../T4-own-and-sort/haiku-5.5/README.md) | 1/3 | 2/3 |
| [H1 Stack machine](../H1-stack-machine/haiku-5.5/README.md) | – | 3/3 |
| [H2 Modular algebra](../H2-modular-algebra/haiku-5.5/README.md) | – | 0/3 |
| [H3 By-name side effects](../H3-side-effects/haiku-5.5/README.md) | – | 2/3 |
| [H4 Shortest paths](../H4-shortest-paths/haiku-5.5/README.md) | – | 2/3 |

Conditions: **A** implementation notes only; **C** full Revised Report + notes.

## What goes wrong (all 36 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| the text does not start with `begin` (a `program` header, a title or prose before it) | 264 |
| identifiers used without a declaration in scope | 34 |
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 22 |
| number syntax (exponent written `e`, or `.5` style constants) | 8 |
| text after the final `end` (a second program or a stray `;`) | 4 |
| the same name declared twice in one block | 4 |
| characters MARST does not accept (e.g. `_` in names, `{ }`) | 2 |

| Borrowed from other languages | Programs |
|---|---|
| a `while` statement (ALGOL 60 only has `for … while …`) | 3 |
| Pascal comments `{ }` / `(* *)` | 2 |
| underscores in identifiers | 1 |
