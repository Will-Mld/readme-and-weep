# T2 Man or boy × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (A-Velm 0/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A-Velm `A_velm` | the Velm notes only (keywords listed, but not what they mean) | 0/5 |  | rejected by the translator 5 | 26 s | [A_velm.txt](prompts/A_velm.txt) |
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 5/5 |  | – | 12 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 5/5 |  | – | 44 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 |  | – | 15 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek i, r;
  tek dov A(k, x1, x2, x3, x4, x5);
    vok x1, x2, x3, x4, x5;
    tek k, x1, x2, x3, x4, x5;
  soru
    tek dov B;
    soru
      k := k - 1;
      B := A := A(k, B, x1, x2, x3, x4)
    nelo;
    kiv k <= 0 dau A := x4 + x5 mez B
  nelo;
  rax i := 0 jeb 1 gom 11 pul
  soru
    r := A(i, 2, -3, 1, -1, 4);
    skn(1, r);
    sks(1, "\n")
  nelo
nelo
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
| [A_velm-s01](attempts/A_velm-s01.md) | rejected by the translator | tr | 28 lines | rejected by the Velm translator: `line 11: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s02](attempts/A_velm-s02.md) | rejected by the translator | tr | 34 lines | rejected by the Velm translator: `line 12: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s03](attempts/A_velm-s03.md) | rejected by the translator | tr | 25 lines | rejected by the Velm translator: `line 11: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s04](attempts/A_velm-s04.md) | rejected by the translator | tr | 34 lines | rejected by the Velm translator: `line 11: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s05](attempts/A_velm-s05.md) | rejected by the translator | tr | 22 lines | rejected by the Velm translator: `line 13: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | ran → tr → ran×2 → tr×7 → rt-err → ran → rt-err×2 → final ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s02](attempts/E_velm-s02.md) | correct | rt-err → ran×3 → tr → ran → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s03](attempts/E_velm-s03.md) | correct | tr×3 → ran×3 → rt-err → tr → ran×2 → ok → ran → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s04](attempts/E_velm-s04.md) | correct | rt-err → ran×2 → rt-err → ran → ok → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s05](attempts/E_velm-s05.md) | correct | tr → ran → tr×3 → ran → tr → ran → rt-err → tr → ran → tr → ok×2 → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | ok → final ok | 30 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ok → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
