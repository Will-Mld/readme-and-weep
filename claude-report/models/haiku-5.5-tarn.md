# Haiku 5.5 in Tarn

[Report](../README.md)

**Model:** `claude-haiku-5-5`, run through Claude Code at `medium` effort (see [method](../method.md)).

## Correct programs per task and condition

| Task | C-Tarn |
|---|---|
| [T1 Jensen sum](../T1-jensen-sum/haiku-5.5-tarn/README.md) | 3/3 |
| [T2 Man or boy](../T2-man-or-boy/haiku-5.5-tarn/README.md) | 1/3 |
| [T3 N-queens](../T3-n-queens/haiku-5.5-tarn/README.md) | 3/3 |
| [T4 own + sort](../T4-own-and-sort/haiku-5.5-tarn/README.md) | 3/3 |

Conditions: **C-Tarn** the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer.

## What goes wrong (all 12 programs it wrote, including tool-call tests and repairs)

| Compiler error kind | Errors |
|---|---|
| syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) | 3 |

| Borrowed from other languages | Programs |
|---|---|
| none | |
