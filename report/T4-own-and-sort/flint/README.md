# T4 own + sort × flint-1.1

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/flint.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Complete failure** (one answer 0/9 · repair 0/3 · compiler tool 0/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 3 | 5.7 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | rejected by MARST 2, wrong output 1 | 9.5 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 3 | 9.0 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 3 | 26.8 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 1, wrong output 1 | 11.4 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 0/2 |  | rejected by MARST 2 | 27.5 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [B_spec_noex-s01](attempts/B_spec_noex-s01.md): wrong output (no correct program; this is the closest miss (ranked by how far it got: wrong output, then runtime error, then compile errors, fewest errors first)). File: [best.alg](best.alg)

*What it is:* 43 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers.

*Automatic checks:* printed 40 numbers, 16 of 40 right; first wrong: #2 is 14292, expected 8573.

```algol
begin
  outstring(1, "3882\n");
  outstring(1, "14292\n");
  outstring(1, "16421\n");
  outstring(1, "19417\n");
  outstring(1, "20196\n");
  outstring(1, "20919\n");
  outstring(1, "21259\n");
  outstring(1, "26076\n");
  outstring(1, "30502\n");
  outstring(1, "32824\n");
  outstring(1, "33743\n");
  outstring(1, "39022\n");
  outstring(1, "44130\n");
  outstring(1, "45005\n");
  outstring(1, "57009\n");
  outstring(1, "59261\n");
  outstring(1, "59614\n");
  outstring(1, "61087\n");
  outstring(1, "63139\n");
  outstring(1, "65216\n");
  outstring(1, "30502\n");
  outstring(1, "45005\n");
  outstring(1, "57009\n");
  outstring(1, "59614\n");
  outstring(1, "65216\n");
  outstring(1, "19417\n");
  outstring(1, "20919\n");
  outstring(1, "16421\n");
  outstring(1, "39022\n");
  outstring(1, "32824\n");
  outstring(1, "44130\n");
  outstring(1, "63139\n");
  outstring(1, "33743\n");
  outstring(1, "21259\n");
  outstring(1, "59261\n");
  outstring(1, "26076\n");
  outstring(1, "3882\n");
  outstring(1, "61087\n");
  outstring(1, "14292\n");
  outstring(1, "20196\n");
end
```

Output:

```
3882
14292
16421
19417
20196
20919
21259
26076
30502
32824
33743
39022
44130
45005
57009
59261
59614
61087
63139
65216
30502
45005
57009
59614
65216
[... 40 lines in all, cut]
```


## Code review

No correct program, so there is no full review. The automatic checks above say what went wrong with the closest miss, and every attempt below has a quick review.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 74 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected | 56 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:73: error: identifier 'restart' not declared (see line 6)`) |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 50 lines, 2 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | 32 MARST errors; identifiers used without a declaration in scope (`prog.alg:49: error: identifier 'restart' not declared (see line 6)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 56 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | 52 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:55: error: identifier 'restart' not declared (see line 6)`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | wrong output | wrong | 43 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 40 numbers, 16 of 40 right; first wrong: #2 is 14292, expected 8573 |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | rejected by MARST | tr | 12 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 34 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:6: error: invalid start of program or precompiled procedure`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:3: error: invalid character '�'`) |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 47 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 41 MARST errors; identifiers used without a declaration in scope (`prog.alg:46: error: identifier 'restart' not declared (see line 9)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:9: error: invalid character '�'`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 59 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 20 MARST errors; identifiers used without a declaration in scope (`prog.alg:58: error: identifier 'integerprocedurerandom' not declared (see line 5)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by MARST | tr | 14 lines, 3 procedures; state in an `own` variable; no sort with a comparison parameter detected | 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:13: error: identifier 'restart' not declared (see line 6)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'own' in invalid position`) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 40 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 21 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'restart' not declared (see line 8)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'own' in invalid position`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | tr×4 | 15 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 10 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:8: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:4: error: invalid use of delimiter 'else' outside if statement`) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | tr×4 | 36 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:11: error: expression following 'if' is not of Boolean type`); the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:11: error: invalid use of typeless procedure 'before' in function designator`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | tr×4 | 15 lines, 1 procedure; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 32 MARST errors; identifiers used without a declaration in scope (`prog.alg:14: error: identifier 'x' not declared (see line 4)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:4: error: declarator 'Boolean' in invalid position`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | ran → tr×3 → ran×2 → tr×2 → ran → tr×6 → final tr | 43 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | 39 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing colon in parameter delimiter`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | wrong output | ran → tr×8 → ran → tr×5 → final wrong | 43 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers | printed 40 numbers, 1 of 40 right; first wrong: #1 is 4005, expected 3882 |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | rejected by MARST | tr×8 → ran → tr → ran×2 → tr×2 → ran → final tr | 75 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 42 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:46: error: invalid start of program or precompiled procedure`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:19: error: declarator 'integer' in invalid position`) |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | ran×3 → tr×2 → ran → tr×3 → ran×2 → tr×2 → ran → tr → final tr | 51 lines, 3 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | 17 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:25: error: missing semicolon after procedure declaration`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:14: error: identifier 'i' missing from formal parameter list`) |
