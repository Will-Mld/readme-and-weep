# Opus 5.5 in Velm

[Report](../README.md)

**Model:** `claude-opus-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | A-Velm | C-Velm | E-Velm | F-Velm |
|---|---|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/opus-5.5-velm/README.md) | 0/5 | 4/5 | 2/5 | 5/5 |
| [T2 Man or boy](../T2-man-or-boy/opus-5.5-velm/README.md) | 0/5 | 5/5 | 5/5 | 5/5 |
| [T3 N-queens](../T3-n-queens/opus-5.5-velm/README.md) | 1/5 | 5/5 | 5/5 | 5/5 |
| [T4 own + sort](../T4-own-and-sort/opus-5.5-velm/README.md) | 0/5 | 5/5 | 4/5 | 5/5 |
| [H1 Stack machine](../H1-stack-machine/opus-5.5-velm/README.md) | – | 5/5 | 3/3 | 5/5 |
| [H2 Modular algebra](../H2-modular-algebra/opus-5.5-velm/README.md) | – | 5/5 | 2/3 | 5/5 |
| [H3 By-name side effects](../H3-side-effects/opus-5.5-velm/README.md) | – | 5/5 | 3/3 | 5/5 |
| [H4 Shortest paths](../H4-shortest-paths/opus-5.5-velm/README.md) | – | 5/5 | 3/3 | 5/5 † |

Conditions: **A-Velm** the Velm notes only (keywords listed, but not what they mean); **C-Velm** the Velm report + Velm notes, one answer; **E-Velm** the Velm notes + the tool, no report; **F-Velm** the Velm report + notes + the tool.

## What goes wrong (all 586 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| type or kind mismatch between actual and formal parameter, or in an assignment | 241 |
| rejected by the Velm translator (first message only) | 162 |
| other | 32 |
| procedure heading: formal parameters, `value` part and specifications do not agree | 17 |
| the text does not start with `begin` (a `program` header, a title or prose before it) | 6 |
| identifiers used without a declaration in scope | 6 |
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 4 |

| Borrowed from other languages | Programs |
|---|---|
| `print`/`writeln` calls | 21 |
