# T3 N-queens × Opus 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 7 s | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 3/3 |  | – | 6 s | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 7 s | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 3/3 |  | – | 6 s | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 10/10 |  | – | 9 s | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 10/10 |  | – | 9 s | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 42 lines, 1 procedure; recursive place; Boolean arrays.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], up[2:20], down[-9:9];

  procedure place(row);
    value row;
    integer row;
  begin
    integer c;
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if !col[c] & !up[row + c] & !down[row - c] then
        begin
          col[c] := true;
          up[row + c] := true;
          down[row - c] := true;
          place(row + 1);
          col[c] := false;
          up[row + c] := false;
          down[row - c] := false
        end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    up[i] := false;
  for i := -9 step 1 until 9 do
    down[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```

Output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 50 lines, 2 procedures; recursive place; Boolean arrays | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 46 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | correct | ok | 44 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | correct | ok | 44 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | correct | ok | 52 lines, 2 procedures; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 41 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 39 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 40 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | ok | 41 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | correct | ok → final ok | 34 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | ok → final ok | 34 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | ok → final ok | 34 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | ok → final ok | 34 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | ok → final ok | 42 lines, 2 procedures; recursive place | none found by the automatic checks |  |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | ok → final ok | 32 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | correct | ok → final ok | 34 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
