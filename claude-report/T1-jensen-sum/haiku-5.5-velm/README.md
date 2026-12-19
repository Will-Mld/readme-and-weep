# T1 Jensen sum × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 54 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | runtime error 3 | 147 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 42 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 17 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek kk, ii, jj, n1, n3;
wob x2, x4;
tek hup a[1:4, 1:5], b[1:5, 1:4];
wob dov Sum (idx, lo, hi, f); vok idx, f; tek idx, lo, hi; wob f;
soru wob acc; acc:=0; rax idx:=lo jeb 1 gom hi+1 pul acc:=acc+f; Sum:=acc nelo;
rax ii:=1 jeb 1 gom 4 pul rax jj:=1 jeb 1 gom 5 pul soru a[ii,jj]:=ii+jj; b[jj,ii]:=jj-ii nelo;
n1:=Sum(kk,1,10,kk*kk);
skn(1,n1); sks(1,"\n");
x2:=Sum(kk,1,100,1/kk);
skr(1,x2); sks(1,"\n");
n3:=Sum(ii,1,3,Sum(jj,1,4,a[ii,jj]*b[jj,ii]));
skn(1,n3); sks(1,"\n");
x4:=Sum(kk,1,50,1/(kk*(kk+1)));
skr(1,x4); sks(1,"\n")
nelo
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 17 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 22 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 20 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | runtime error | ran×2 → tr×2 → rt-err → ran×2 → tr → ran×4 → rt-err×3 → final rt-err | 32 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | tr×9 → rt-err → ran×5 → final rt-err | 22 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s03](attempts/E_velm-s03.md) | runtime error | tr×13 → rt-err → ran → final rt-err | 27 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | tr → ok → final ok | 22 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | tr → ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 18 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
