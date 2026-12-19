# T2 Man or boy × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 16 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | runtime error 3 | 50 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 19 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```velm
soru
    tek i;

    tek dov A(k, x1, x2, x3, x4, x5);
    vok x1, x2, x3, x4, x5;
    tek k, x1, x2, x3, x4, x5;
    soru
        tek d;

        tek dov B;
        soru
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        nelo;

        kiv k <= 0 dau
            A := x4 + x5
        mez
            d := B
    nelo;

    rax i := 0 jeb 1 gom 11 pul
    soru
        skn(1, A(i, 2, -3, 1, -1, 4));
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | runtime error | ran → tr×10 → ran×2 → tr×2 → final rt-err | 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | ran → tr×8 → ran → tr×2 → ran → tr → ran → final rt-err | 22 lines, 2 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s03](attempts/E_velm-s03.md) | runtime error | ran → tr×10 → ran×3 → tr → final rt-err | 32 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → ran → ok → final ok | 27 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
