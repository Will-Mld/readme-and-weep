# Sonnet 5.5

[Report](../README.md)

**Model:** `claude-sonnet-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | A | C |
|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/sonnet-5.5/README.md) | 3/3 | 3/3 |
| [T2 Man or boy](../T2-man-or-boy/sonnet-5.5/README.md) | 3/3 | 3/3 |
| [T3 N-queens](../T3-n-queens/sonnet-5.5/README.md) | 3/3 | 3/3 |
| [T4 own + sort](../T4-own-and-sort/sonnet-5.5/README.md) | 3/3 | 3/3 |
| [H1 Stack machine](../H1-stack-machine/sonnet-5.5/README.md) | – | 3/3 |
| [H2 Modular algebra](../H2-modular-algebra/sonnet-5.5/README.md) | – | 3/3 |
| [H3 By-name side effects](../H3-side-effects/sonnet-5.5/README.md) | – | 3/3 |
| [H4 Shortest paths](../H4-shortest-paths/sonnet-5.5/README.md) | – | 3/3 |

Conditions: **A** implementation notes only; **C** full Revised Report + notes.

## What goes wrong (all 36 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| none | |

| Borrowed from other languages | Programs |
|---|---|
| `print`/`writeln` calls | 8 |
