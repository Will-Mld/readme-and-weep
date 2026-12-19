# T1 Jensen sum × Sonnet 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 10 s | [C_tarn.txt](prompts/C_tarn.txt) |

## Best program

From [C_tarn-s01](attempts/C_tarn-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
  kam i, j, k, n, r;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib Sigma(idx, lo, hi, term);
    yor lo, hi;
    kam idx, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv idx := lo nep 1 lum hi ra
      s := s + term;
    Sigma := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i, j] := i + j;
      b[j, i] := j - i
    eki;

  r := Sigma(i, 1, 10, i * i);
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(k, 1, 100, 1 / k));
  emits(1, "\n");

  r := Sigma(i, 1, 3, Sigma(j, 1, 4, a[i, j] * b[j, i]));
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(n, 1, 50, 1 / (n * (n + 1))));
  emits(1, "\n")
eki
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 39 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
