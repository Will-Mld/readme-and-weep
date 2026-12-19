# Haiku 5.5 in Velm

[Report](../README.md)

**Model:** `claude-haiku-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | C-Velm | E-Velm | F-Velm |
|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/haiku-5.5-velm/README.md) | 3/3 | 0/3 | 3/3 |
| [T2 Man or boy](../T2-man-or-boy/haiku-5.5-velm/README.md) | 3/3 | 0/3 | 2/3 |
| [T3 N-queens](../T3-n-queens/haiku-5.5-velm/README.md) | 1/3 | 0/3 | 3/3 |
| [T4 own + sort](../T4-own-and-sort/haiku-5.5-velm/README.md) | 0/3 | 0/3 † | 3/3 |
| [H1 Stack machine](../H1-stack-machine/haiku-5.5-velm/README.md) | 2/3 | – | 2/3 |
| [H2 Modular algebra](../H2-modular-algebra/haiku-5.5-velm/README.md) | 0/3 | – | 2/2 |
| [H3 By-name side effects](../H3-side-effects/haiku-5.5-velm/README.md) | 0/3 | – | 3/3 |
| [H4 Shortest paths](../H4-shortest-paths/haiku-5.5-velm/README.md) | 1/3 | – | 2/3 |

Conditions: **C-Velm** the Velm report + Velm notes, one answer; **E-Velm** the Velm notes + the tool, no report; **F-Velm** the Velm report + notes + the tool.

## What goes wrong (all 299 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| rejected by the Velm translator (first message only) | 91 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 85 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 25 |
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 18 |
| other | 16 |
| identifiers used without a declaration in scope | 7 |
| the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) | 4 |

| Borrowed from other languages | Programs |
|---|---|
| none | |
