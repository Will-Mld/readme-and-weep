# T2 Man or boy × Haiku 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**Mostly wrong** (C-Tarn 1/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 1/3 |  | runtime error 1, rejected by the translator 1 | 45 s | [C_tarn.txt](prompts/C_tarn.txt) |

## Best program

From [C_tarn-s01](attempts/C_tarn-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 9 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```tarn
ova kam n;
kam mib A (k, x1, x2, x3, x4, x5); yor k; kam k, x1, x2, x3, x4, x5;
ova
  kam mib B; ova k := k-1; B := A(k, B, x1, x2, x3, x4) eki;
  zu k<=0 ba A := x4+x5 ko A := B
eki;
tiv n := 0 nep 1 lum 10 ra ova emitn(1, A(n, 2, -3, 1, -1, 4)); emits(1, "\n") eki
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 9 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | runtime error | rt-err | 11 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) | algorithm: 'A:=B' inside procedure B is a recursive call of B -> infinite recursion, crash with no message; standard form is A:=B:=A(..) |
| [C_tarn-s03](attempts/C_tarn-s03.md) | rejected by the translator | tr | 8 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | 3 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: missing semicolon after procedure declaration`) | syntax: tarn program ends at line 7 'unexpected eof / missing eki' (unbalanced brackets, no mez/ko closed) |
