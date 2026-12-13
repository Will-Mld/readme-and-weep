# T2 Man or boy × gpt-oss 20B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/gpt-oss.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Complete failure** (one answer 0/9 · repair 0/3 · compiler tool 0/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 2, no program 1 | 16.2 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | rejected by MARST 2, no program 1 | 17.0 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | no program 2, rejected by MARST 1 | 21.9 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 3 | 47.5 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 2 | 24.9 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 0/2 |  | wrong output 1, rejected by MARST 1 | 27.4 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [F_agent_spec-s01](attempts/F_agent_spec-s01.md): wrong output (no correct program; this is the closest miss (ranked by how far it got: wrong output, then runtime error, then compile errors, fewest errors first)). File: [best.alg](best.alg)

*What it is:* 14 lines, 0 procedures; not Knuth's structure.

*Automatic checks:* printed 11 numbers, 3 of 11 right; first wrong: #1 is 0, expected 3.

```algol
begin
  integer i, res;
  for i := 0 step 1 until 10 do
    begin
      if i = 0 then
        res := 0
      else
        res := 1;
      outinteger(1, res);
      outstring(1, "\n");
    end;
  stop
end
```

Output:

```
0 
1 
1 
1 
1 
1 
1 
1 
1 
1 
1
```


## Code review

No correct program, so there is no full review. The automatic checks above say what went wrong with the closest miss, and every attempt below has a quick review.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 24 lines, 0 procedures; not Knuth's structure | 5 MARST errors; identifiers used without a declaration in scope (`prog.alg:23: error: identifier 'B' not declared (see line 8)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing semicolon after type declaration`) |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 24 lines, 0 procedures; not Knuth's structure | 15 MARST errors; identifiers used without a declaration in scope (`prog.alg:23: error: identifier 'k' not declared (see line 6)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing right parenthesis after formal parameter list`) |
| [A_notes-s03](attempts/A_notes-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 56 lines, 7 procedures; Knuth's structure: A with a local B; x1..x5 specified as procedures | 26 MARST errors; the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:6: error: invalid use of typeless procedure identifier 'const2' in left part of assignment statement`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:7: error: type of identifier 'const2' in left part of assignment statement incompatible with type of `) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 32 lines, 7 procedures; not Knuth's structure | 15 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:19: error: invalid character '_'`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:24: error: invalid start of program or precompiled procedure`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by MARST | tr | 31 lines, 3 procedures; Knuth's structure: A with a local B; x1..x5 called by name | 3 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:11: error: formal parameter 'k' not specified`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:20: error: invalid use of delimiter 'else' outside if statement`) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | none → rt-err×2 → tr | 30 lines, 3 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 called by name | 1 MARST error; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:13: error: formal parameter 'x1' called by name and passed as actual parameter conflicts with kind of`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | tr×4 | 44 lines, 7 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 specified as procedures | 30 MARST errors; the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:9: error: invalid use of typeless procedure identifier 'B' in left part of assignment statement`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:10: error: invalid type of assigned expression in assignment statement`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | none → tr×3 | 63 lines, 7 procedures; not Knuth's structure | 40 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:4: error: declarator 'integer' in invalid position`); identifiers used without a declaration in scope (`prog.alg:62: error: identifier 'p2' not declared (see line 6)`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | tr×2 → ran×2 → tr×11 → final tr | 49 lines, 6 procedures; not Knuth's structure | 19 MARST errors; identifiers used without a declaration in scope (`prog.alg:48: error: identifier 'k' not declared (see line 31)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:7: error: invalid character '_'`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | tr×4 → ran → tr×10 → final tr | 24 lines, 0 procedures; not Knuth's structure | 6 MARST errors; identifiers used without a declaration in scope (`prog.alg:23: error: identifier 'B' not declared (see line 8)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing semicolon after type declaration`) |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | wrong output | tr×5 → final wrong | 14 lines, 0 procedures; not Knuth's structure | printed 11 numbers, 3 of 11 right; first wrong: #1 is 0, expected 3 |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | tr×2 → ran → tr×7 → ran → tr×2 → timeout → tr → final tr | 52 lines, 8 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 specified as procedures | 1 MARST error; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:30: error: identifier 'B' missing from formal parameter list`) |
