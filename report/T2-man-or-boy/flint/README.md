# T2 Man or boy × flint-1.1

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/flint.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Complete failure** (one answer 0/9 · repair 0/3 · compiler tool 0/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | wrong output 2, no program 1 | 9.0 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | wrong output 2, rejected by MARST 1 | 8.5 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 2, wrong output 1 | 8.5 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 2, wrong output 1 | 31.4 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | wrong output 2 | 18.3 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 0/2 |  | wrong output 1, rejected by MARST 1 | 26.9 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): wrong output (no correct program; this is the closest miss (ranked by how far it got: wrong output, then runtime error, then compile errors, fewest errors first)). File: [best.alg](best.alg)

*What it is:* 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers.

*Automatic checks:* printed 11 numbers, 5 of 11 right; first wrong: #5 is 2, expected 1.

```algol
begin
  outinteger(1, 3);
  outinteger(1, 0);
  outinteger(1, -2);
  outinteger(1, -1);
  outinteger(1, 2);
  outinteger(1, 1);
  outinteger(1, 0);
  outinteger(1, -1);
  outinteger(1, -2);
  outinteger(1, -3);
  outinteger(1, -4);
end
```

Output:

```
3 0 -2 -1 2 1 0 -1 -2 -3 -4
```


## Code review

No correct program, so there is no full review. The automatic checks above say what went wrong with the closest miss, and every attempt below has a quick review.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | wrong output | wrong | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 4 of 11 right; first wrong: #5 is -4, expected 1 |
| [A_notes-s02](attempts/A_notes-s02.md) | wrong output | wrong | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 5 of 11 right; first wrong: #5 is 2, expected 1 |
| [A_notes-s03](attempts/A_notes-s03.md) | no program | none | no program | no program in the reply: no code block |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | wrong output | wrong | 13 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 10 numbers, 4 of 11 right; first wrong: #5 is 2, expected 1 |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | rejected by MARST | tr | 17 lines, 2 procedures; not Knuth's structure | 17 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:8: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:16: error: identifier 'k' not declared (see line 2)`) |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | wrong output | wrong | 5 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 4 of 11 right; first wrong: #5 is 5, expected 1 |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 4 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | 9 MARST errors; identifiers used without a declaration in scope (`prog.alg:3: error: identifier 'print3' not declared (see line 2)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: invalid use of identifier 'print'`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | wrong output | wrong | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 3 of 11 right; first wrong: #4 is -6, expected -1 |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 6 lines, 0 procedures; not Knuth's structure | 7 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing colon in parameter delimiter`); identifiers used without a declaration in scope (`prog.alg:5: error: identifier 'k' not declared (see line 2)`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | wrong output | tr → wrong×3 | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 4 of 11 right; first wrong: #5 is -2, expected 1 |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | tr×4 | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing right parenthesis after actual parameter list`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | tr×4 | 22 lines, 2 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 called by name | 6 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:16: error: missing semicolon after procedure declaration`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | wrong output | ran×2 → final wrong | 15 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 5 of 11 right; first wrong: #6 is -3, expected 1 |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | wrong output | ran×4 → final wrong | 15 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 4 of 11 right; first wrong: #5 is 0, expected 1 |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | wrong output | ran×3 → final wrong | 4 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 11 numbers, 1 of 11 right; first wrong: #2 is 3, expected 0 |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | tr×2 → rt-err → tr → ran → tr×7 → final tr | 14 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing right parenthesis after actual parameter list`) |
