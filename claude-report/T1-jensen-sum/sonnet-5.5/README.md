# T1 Jensen sum × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 7 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 10 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```algol
begin
    integer i, j, k, n;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        real s;
        s := 0.0;
        for index := lower step 1 until upper do
            s := s + term;
        sum := s
    end;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    outinteger(1, sum(i, 1, 10, i*i));
    outstring(1, "\n");

    outreal(1, sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    outinteger(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i])));
    outstring(1, "\n");

    outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
```

Output:

```
385 
5.18737751764 
34 
0.980392156863
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 37 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
