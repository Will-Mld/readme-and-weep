# T3 N-queens × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**Mixed** (A 1/3 · C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 1/3 |  | rejected by the translator 2 | 13 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 19 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s03](attempts/A_notes-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 42 lines, 1 procedure; recursive place; Boolean arrays.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer n, k, count;
  Boolean array colf[1:10], d1[1:20], d2[1:20];

  procedure place(row, m);
    value row, m;
    integer row, m;
  begin
    integer c;
    if row > m then
      count := count + 1
    else
      for c := 1 step 1 until m do
        if !colf[c] & !d1[row + c] & !d2[row - c + 10] then
        begin
          colf[c] := true;
          d1[row + c] := true;
          d2[row - c + 10] := true;
          place(row + 1, m);
          colf[c] := false;
          d1[row + c] := false;
          d2[row - c + 10] := false
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for k := 1 step 1 until 10 do
      colf[k] := false;
    for k := 1 step 1 until 20 do
    begin
      d1[k] := false;
      d2[k] := false
    end;
    count := 0;
    place(1, n);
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
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by the translator | tr | 43 lines, 2 procedures; recursive place | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:13: error: invalid use of relational operator`); identifiers used without a declaration in scope (`prog.alg:42: error: identifier 'corabs' not declared (see line 13)`) | syntax: ALGOL syntax errors from notes only: translate |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by the translator | tr | 41 lines, 1 procedure; recursive place | 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:17: error: missing 'then' delimiter`); identifiers used without a declaration in scope (`prog.alg:40: error: identifier 'andd1' not declared (see line 17)`) | syntax: ALGOL syntax errors from notes only: translate |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 41 lines, 1 procedure; recursive solve; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 37 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
