# T4 own + sort × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 0/3 · E-Velm 0/3 † · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 0/3 |  | rejected by the translator 2, wrong output 1 | 66 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 † |  | rejected by the translator 2, wrong output 1 | 162 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 73 s | [F_velm.txt](prompts/F_velm.txt) |

† The tool failed to start in E_velm-s02; see [method](../../method.md#what-was-redone-or-left-out).

## Best program

From [F_velm-s02](attempts/F_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 33 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  hup a[1:21];
  tek i, ignore;
  tek dov random(restart); cay restart;
    soru bix tek state; tek t;
      kiv restart dau state := 1 mez soru t := (25173*state) + 13849; state := t - 65536*(t % 65536) nelo;
      random := state
    nelo;
  cay dov lessxy(x, y); tek x, y;
    soru lessxy := x < y nelo;
  cay dov greater(x, y); tek x, y;
    soru tek mx, my;
      mx := x - 100*(x % 100);
      my := y - 100*(y % 100);
      greater := (mx < my) | ((mx = my) & (x > y))
    nelo;
  dov sortarr(a, n, before); hup a; tek n; cay dov before;
    soru tek i, j, m, tmp;
      rax i := 1 jeb 1 gom n pul
        soru
          m := i;
          rax j := i+1 jeb 1 gom n+1 pul kiv before(a[j], a[m]) dau m := j;
          tmp := a[i]; a[i] := a[m]; a[m] := tmp
        nelo
    nelo;
  ignore := random(lej);
  rax i := 1 jeb 1 gom 21 pul a[i] := random(pyx);
  sortarr(a, 20, lessxy);
  rax i := 1 jeb 1 gom 21 pul soru skn(1, a[i]); sks(1, "\n") nelo;
  sortarr(a, 20, greater);
  rax i := 1 jeb 1 gom 21 pul soru skn(1, a[i]); sks(1, "\n") nelo
nelo
```

Output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
44130 
51934 
63139 
21259 
8573 
26076 
3882 
35284 
61087 
20196
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | rejected by the translator | tr | 34 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:29: error: type of array 'arr' passed as actual parameter conflicts with type of formal array 'a' as `) | syntax: 'dov sort(a,n,before); hup a;' untyped array spec vs integer actual array |
| [C_velm-s02](attempts/C_velm-s02.md) | rejected by the translator | tr | 32 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:27: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`) | syntax: 'hup a;' untyped array spec vs 'tek hup a[1:21]' actual |
| [C_velm-s03](attempts/C_velm-s03.md) | wrong output | wrong | 34 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882 | missed-rule: rule 2 (right-grouped ops): 'x:=25173*state+13849' = 25173*(state+13849): first value 4154 not 3882 |
| [E_velm-s01](attempts/E_velm-s01.md) | wrong output | tr×2 → ran → tr×3 → ran → tr×5 → ran → tr×2 → final wrong | 60 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | printed 38 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [E_velm-s02](attempts/E_velm-s02.md) | rejected by the translator | final tr | 48 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 11 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:6: error: expression following 'if' is not of Boolean type`); operand preceding '%' is not of integer type (`prog.alg:7: error: operand preceding '%' is not of integer type`) | guessed-keyword: keyword/type error |
| [E_velm-s03](attempts/E_velm-s03.md) | rejected by the translator | tr → ran×2 → tr → ran → tr → ran → tr×5 → ran → tr×2 → final tr | 41 lines | rejected by the Velm translator: `line 2: a variable name expected, found 'gix'` | guessed-keyword / ran-out-of-calls: keyword/type error without spec after compiler calls; ran out of 15 calls |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ran×6 → ok → final ok | 28 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ran×2 → ok → final ok | 33 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | tr×2 → ran×3 → ok → final ok | 25 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
