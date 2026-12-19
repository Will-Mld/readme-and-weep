# T3 N-queens × Opus 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3 · F-Tarn 4/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 6 s | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 4/4 |  | – | 10 s | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [C_tarn-s01](attempts/C_tarn-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
  kam n, count, i;
  hep gos col[1:10], d1[2:20], d2[-9:9];

  mib place(r); yor r; kam r;
  ova
    kam c;
    zu r > n ba count := count + 1
    ko
      tiv c := 1 nep 1 lum n ra
        zu !col[c] & !d1[r+c] & !d2[r-c] ba
        ova
          col[c] := jiv;
          d1[r+c] := jiv;
          d2[r-c] := jiv;
          place(r+1);
          col[c] := kuz;
          d1[r+c] := kuz;
          d2[r-c] := kuz
        eki
  eki;

  tiv i := 1 nep 1 lum 10 ra col[i] := kuz;
  tiv i := 2 nep 1 lum 20 ra d1[i] := kuz;
  tiv i := -9 nep 1 lum 9 ra d2[i] := kuz;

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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 40 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_tarn-s02](attempts/F_tarn-s02.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_tarn-s03](attempts/F_tarn-s03.md) | correct | ok → final ok | 33 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_tarn-s04](attempts/F_tarn-s04.md) | correct | ok → final ok | 31 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
