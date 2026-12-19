# T3 N-queens × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 5 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 6 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time.

*Automatic checks:* none found by the automatic checks.

```algol
begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        integer count, i;
        Boolean array col[1:n], diag1[2:2*n], diag2[1-n:n-1];

        procedure place(row);
            value row;
            integer row;
        begin
            integer c;
            if row > n then
                count := count + 1
            else
                for c := 1 step 1 until n do
                    if !col[c] & !diag1[row+c] & !diag2[row-c] then
                    begin
                        col[c] := diag1[row+c] := diag2[row-c] := true;
                        place(row + 1);
                        col[c] := diag1[row+c] := diag2[row-c] := false
                    end
        end place;

        for i := 1 step 1 until n do col[i] := false;
        for i := 2 step 1 until 2*n do diag1[i] := false;
        for i := 1-n step 1 until n-1 do diag2[i] := false;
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
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 40 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 47 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 39 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 43 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
