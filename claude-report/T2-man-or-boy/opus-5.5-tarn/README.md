# T2 Man or boy × Opus 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3 · F-Tarn 4/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 12 s | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 4/4 |  | – | 15 s | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [C_tarn-s01](attempts/C_tarn-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
  kam n;
  kam mib A(k, x1, x2, x3, x4, x5);
    yor k;
    kam k, x1, x2, x3, x4, x5;
  ova
    kam mib B;
    ova
      k := k - 1;
      B := A := A(k, B, x1, x2, x3, x4)
    eki B;
    zu k <= 0 ba A := x4 + x5 ko B
  eki A;

  tiv n := 0 nep 1 lum 10 ra
  ova
    emitn(1, A(n, 2, -3, 1, -1, 4));
    emits(1, "\n")
  eki
eki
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | ok → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_tarn-s02](attempts/F_tarn-s02.md) | correct | ok → ran → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_tarn-s03](attempts/F_tarn-s03.md) | correct | ok → ran → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_tarn-s04](attempts/F_tarn-s04.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
