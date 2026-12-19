# T2 Man or boy × Opus 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 10 s | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 3/3 |  | – | 12 s | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 14 s | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 3/3 |  | – | 11 s | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 10/10 |  | – | 16 s | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 10/10 |  | – | 13 s | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    begin
      k := k - 1;
      B := A := A(k, B, x1, x2, x3, x4)
    end B;
    if k <= 0 then A := x4 + x5 else B
  end A;

  integer i;

  for i := 0 step 1 until 10 do
  begin
    outinteger(1, A(i, 2, -3, 1, -1, 4));
    outstring(1, "\n")
  end
end
```

Output:

```
3 
0 
-2 
-1 
1 
1 
2 
1 
-8 
-31 
-75
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 26 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | correct | ok | 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | correct | ok | 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | correct | ok | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 29 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | ok | 33 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | ok | 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | correct | tr → ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | ok×2 → final ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | ok → ran → final ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | ok → ran → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | ok → ran → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | tr → ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | tr → ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | ok → final ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | ok → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | ok → ran → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | correct | ok×2 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
