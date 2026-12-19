# T2 Man or boy × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mostly correct** (C-Velm 3/3 · E-Velm 0/3 · F-Velm 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 59 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | runtime error 2, rejected by the translator 1 | 154 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 2/3 |  | runtime error 1 | 35 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 17 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek dov A (k, x1, x2, x3, x4, x5);
vok x1, x2, x3, x4, x5;
tek k, x1, x2, x3, x4, x5;
soru
tek dov B;
soru tek r; k:=k-1; r:=A(k, B, x1, x2, x3, x4); B:=r; A:=r nelo;
kiv k<=0 dau A:=x4+x5 mez A:=B
nelo;
tek n;
rax n:=0 jeb 1 gom 11 pul
soru
skn(1, A(n, 2, -3, 1, -1, 4));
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 17 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | runtime error | tr → rt-err×3 → tr → rt-err×2 → ran → rt-err×4 → ran → tr×2 → final rt-err | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | tr → ran → tr → ran×2 → tr×2 → rt-err×2 → ran → rt-err → tr×3 → rt-err → final rt-err | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s03](attempts/E_velm-s03.md) | rejected by the translator | tr → ran → tr×12 → final tr | 22 lines | rejected by the Velm translator: `line 2: a variable name expected, found 'wob'` | guessed-keyword: keyword/type error |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 13 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | runtime error | rt-err×2 → ran×2 → rt-err×2 → ran → rt-err×2 → ran → rt-err×2 → ran×3 → final rt-err | 10 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | algorithm: 'B := A(...); A := B' same self-call; replacing by 'A := B := A(...)' gives 11/11 ok (instrument check) |
