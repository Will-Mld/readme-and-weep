# T1 Jensen sum × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**Mostly correct** (A 3/3 · C 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 20 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 2/3 |  | rejected by the translator 1 | 24 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 37 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure summ(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    summ := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  outinteger(1, entier(summ(i, 1, 10, 1.0*i*i) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(k, 1, 100, 1.0/k));
  outstring(1, "\n");

  outinteger(1, entier(summ(i, 1, 3, summ(j, 1, 4, 1.0*a[i, j]*b[j, i])) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(n, 1, 50, 1.0/(n*(n+1))));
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
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 37 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by the translator | tr | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 2 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'k' not declared (see line 31)`) | syntax: total(k,1,100,1/k) and total(n,...) use undeclared k, n (only i,j declared) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
