# T2 Man or boy × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 16 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 20 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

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
    if k <= 0 then A := x4 + x5 else A := B
  end A;
  integer n;
  for n := 0 step 1 until 10 do
  begin
    outinteger(1, A(n, 2, -3, 1, -1, 4));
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
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 24 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
