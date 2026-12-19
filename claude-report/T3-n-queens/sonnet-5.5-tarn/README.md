# T3 N-queens × Sonnet 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 8 s | [C_tarn.txt](prompts/C_tarn.txt) |

## Best program

From [C_tarn-s03](attempts/C_tarn-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 31 lines, 1 procedure; recursive place.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
    kam n, count, i;
    kam gos col[1:10], up[2:20], down[-9:9];

    mib place(r); yor r; kam r;
    ova
        kam c;
        tiv c := 1 nep 1 lum n ra
            zu col[c] = 0 & up[r+c] = 0 & down[r-c] = 0 ba
            ova
                col[c] := up[r+c] := down[r-c] := 1;
                zu r = n ba count := count + 1
                ko place(r+1);
                col[c] := up[r+c] := down[r-c] := 0
            eki
    eki;

    tiv i := 1 nep 1 lum 10 ra col[i] := 0;
    tiv i := 2 nep 1 lum 20 ra up[i] := 0;
    tiv i := -9 nep 1 lum 9 ra down[i] := 0;

    tiv n := 1 nep 1 lum 10 ra
    ova
        count := 0;
        place(1);
        emitn(1, n);
        emitn(1, count);
        emits(1, "\n")
    eki
eki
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 37 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 39 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 31 lines, 1 procedure; recursive place | none found by the automatic checks |  |
