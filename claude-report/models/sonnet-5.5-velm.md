# Sonnet 5.5 in Velm

[Report](../README.md)

**Model:** `claude-sonnet-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | C-Velm | E-Velm | F-Velm |
|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/sonnet-5.5-velm/README.md) | 3/3 | 0/3 | 3/3 |
| [T2 Man or boy](../T2-man-or-boy/sonnet-5.5-velm/README.md) | 3/3 | 0/3 | 3/3 |
| [T3 N-queens](../T3-n-queens/sonnet-5.5-velm/README.md) | 3/3 | 0/3 | 3/3 |
| [T4 own + sort](../T4-own-and-sort/sonnet-5.5-velm/README.md) | 2/3 | 0/3 | 3/3 |
| [H1 Stack machine](../H1-stack-machine/sonnet-5.5-velm/README.md) | 3/3 | – | 3/3 |
| [H2 Modular algebra](../H2-modular-algebra/sonnet-5.5-velm/README.md) | 3/3 | – | 3/3 |
| [H3 By-name side effects](../H3-side-effects/sonnet-5.5-velm/README.md) | 3/3 | – | 3/3 |
| [H4 Shortest paths](../H4-shortest-paths/sonnet-5.5-velm/README.md) | 3/3 | – | 3/3 |

Conditions: **C-Velm** the Velm report + Velm notes, one answer; **E-Velm** the Velm notes + the tool, no report; **F-Velm** the Velm report + notes + the tool.

## What goes wrong (all 273 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| rejected by the Velm translator (first message only) | 114 |
| type or kind mismatch between actual and formal parameter, or in an assignment | 37 |
| identifiers used without a declaration in scope | 22 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 1 |

| Borrowed from other languages | Programs |
|---|---|
| `print`/`writeln` calls | 3 |
