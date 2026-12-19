# Opus 5.5

[Report](../README.md)

**Model:** `claude-opus-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | A | B | C | D | E | F |
|---|---|---|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/opus-5.5/README.md) | 3/3 | 3/3 | 3/3 | 3/3 | 10/10 | 10/10 |
| [T2 Man or boy](../T2-man-or-boy/opus-5.5/README.md) | 3/3 | 3/3 | 3/3 | 3/3 | 10/10 | 10/10 |
| [T3 N-queens](../T3-n-queens/opus-5.5/README.md) | 3/3 | 3/3 | 3/3 | 3/3 | 10/10 | 10/10 |
| [T4 own + sort](../T4-own-and-sort/opus-5.5/README.md) | 3/3 | 3/3 | 3/3 | 3/3 | 10/10 | 10/10 |
| [H1 Stack machine](../H1-stack-machine/opus-5.5/README.md) | – | – | 5/5 | – | – | – |
| [H2 Modular algebra](../H2-modular-algebra/opus-5.5/README.md) | – | – | 5/5 | – | – | – |
| [H3 By-name side effects](../H3-side-effects/opus-5.5/README.md) | – | – | 5/5 | – | – | – |
| [H4 Shortest paths](../H4-shortest-paths/opus-5.5/README.md) | – | – | 5/5 | – | – | – |

Conditions: **A** implementation notes only; **B** Revised Report without its examples + notes; **C** full Revised Report + notes; **D** as C, plus up to 3 repair rounds that show the compiler/runtime messages; **E** notes + a compile_and_run tool (up to 15 calls); **F** full Revised Report + notes + the tool.

## What goes wrong (all 244 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| type or kind mismatch between actual and formal parameter, or in an assignment | 12 |

| Borrowed from other languages | Programs |
|---|---|
| `print`/`writeln` calls | 51 |
