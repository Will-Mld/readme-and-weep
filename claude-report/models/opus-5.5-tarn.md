# Opus 5.5 in Tarn

[Report](../README.md)

**Model:** `claude-opus-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | C-Tarn | F-Tarn |
|---|---|---|
| [T1 Jensen sum](../T1-jensen-sum/opus-5.5-tarn/README.md) | 3/3 | 4/4 |
| [T2 Man or boy](../T2-man-or-boy/opus-5.5-tarn/README.md) | 3/3 | 4/4 |
| [T3 N-queens](../T3-n-queens/opus-5.5-tarn/README.md) | 3/3 | 4/4 |
| [T4 own + sort](../T4-own-and-sort/opus-5.5-tarn/README.md) | 3/3 | 4/4 |

Conditions: **C-Tarn** the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer; **F-Tarn** the Tarn report + notes + the tool.

## What goes wrong (all 48 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| none | |

| Borrowed from other languages | Programs |
|---|---|
| `print`/`writeln` calls | 5 |
