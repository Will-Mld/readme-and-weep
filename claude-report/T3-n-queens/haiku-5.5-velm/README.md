# T3 N-queens × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 1/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 1/3 |  | runtime error 1, wrong output 1 | 36 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | rejected by the translator 2, wrong output 1 | 134 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 38 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 27 lines, 1 procedure; recursive place.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek n, cnt, i;
tek hup col[0:25], d1[0:25], d2[0:25];
dov place (r); tek r;
soru tek c;
kiv r=n dau cnt:=cnt+1 mez
soru
rax c:=0 jeb 1 gom n pul
kiv col[c]=0 & d1[r+c]=0 & d2[(r+n-1)-c]=0 dau
soru
col[c]:=1; d1[r+c]:=1; d2[(r+n-1)-c]:=1;
place(r+1);
col[c]:=0; d1[r+c]:=0; d2[(r+n-1)-c]:=0
nelo
nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
cnt:=0;
rax i:=0 jeb 1 gom 25 pul soru col[i]:=0; d1[i]:=0; d2[i]:=0 nelo;
place(0);
skn(1, n);
skn(1, cnt);
sks(1, "\n")
nelo
nelo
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 27 lines, 1 procedure; recursive place | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | runtime error | rt-err | 27 lines, 1 procedure; recursive place | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 2 (right-grouped ops): 'd2[r-c+9]' = r-(c+9) -> negative index, fault line 10 |
| [C_velm-s03](attempts/C_velm-s03.md) | wrong output | wrong | 31 lines, 1 procedure; recursive place | printed 20 numbers, 11 of 20 right; first wrong: #4 is 2, expected 0 | algorithm: place(1) started at row 1 but ends at r=n: n-1 rows placed, counts 1 1 2 4 12 ... |
| [E_velm-s01](attempts/E_velm-s01.md) | wrong output | tr×2 → ran → tr×7 → ran → tr → ran×3 → final wrong | 32 lines, 1 procedure; no recursive procedure | printed 18 numbers, 9 of 20 right; first wrong: #2 is 0, expected 1 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [E_velm-s02](attempts/E_velm-s02.md) | rejected by the translator | tr×9 → ran → tr×5 → final tr | 33 lines | rejected by the Velm translator: `line 6: ';' or 'nelo' expected, found 'r'` | guessed-keyword / ran-out-of-calls: keyword/type error without spec after compiler calls; ran out of 15 calls |
| [E_velm-s03](attempts/E_velm-s03.md) | rejected by the translator | tr×11 → final tr | 2 lines | rejected by the Velm translator: `line 1: the character '`' is not part of the language` | guessed-keyword: keyword/type error |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | rt-err → ok → final ok | 27 lines, 1 procedure; recursive place | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | rt-err×2 → ok → final ok | 22 lines, 1 procedure; recursive place | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | tr → rt-err×2 → ran → ok×2 → final ok | 18 lines, 1 procedure; recursive place | none found by the automatic checks |  |
