# H3 By-name side effects × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 0/3 |  | rejected by the translator 2, wrong output 1 | 122 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 133 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [F_velm-s02](attempts/F_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 66 lines, 8 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru tek c, i, j, k, m, v;
hup w[1:9];
tek dov Md(a, b); tek a, b;
  soru tek r;
    r:=a-b*(a%b);
    kiv r<0 dau r:=r+b;
    Md:=r
  nelo;
tek dov F(x); tek x;
  soru c:=c+1; F:=(x*c)+3 nelo;
tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek tot;
    tot:=0;
    rax d:=lo jeb 1 gom hi+1 pul tot:=tot+e;
    S:=tot
  nelo;
tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek cur, best;
    best:=-1000000000;
    rax d:=lo jeb 1 gom hi+1 pul soru cur:=e; kiv cur>best dau best:=cur nelo;
    Mx:=best
  nelo;
tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru tek q;
    d:=init;
    rax q:=1 jeb 1 gom n+1 pul d:=e;
    It:=d
  nelo;
tek dov Inc(x, s); vok x; tek x, s;
  soru x:=x+s; Inc:=x nelo;
tek dov Rc(n, x); vok x; tek n, x;
  kiv n=0 dau Rc:=x+x mez Rc:=Rc(n-1, (3*x)-n);
dov Swap(x, y); vok x, y; tek x, y;
  soru tek t; t:=x; x:=y; y:=t nelo;
c:=0; i:=0; j:=0; k:=0; m:=0; v:=0;
rax i:=1 jeb 1 gom 9 pul w[i]:=Md((5*i*i)+(3*i)+2, 11);
i:=0;
skn(1, S(i, 1, 6, F(i)+(w[i]*i))); sks(1, "\n");
skn(1, c); sks(1, "\n");
skn(1, S(i, 1, 4, S(j, i, 5, (F(j-i)*2)-j))); sks(1, "\n");
skn(1, c); sks(1, "\n");
skn(1, It(v, 3, 6, Md(((7*v)-F(v))+(3*v), 10007))); sks(1, "\n");
skn(1, c); sks(1, "\n");
skn(1, Mx(k, 1, 7, S(i, 1, k, (F(i)*k)-w[i]))); sks(1, "\n");
skn(1, c); sks(1, "\n");
skn(1, Rc(5, F(2))); sks(1, "\n");
skn(1, c); sks(1, "\n");
skn(1, Rc(4, S(i, 1, 3, F(i)+i))); sks(1, "\n");
skn(1, c); sks(1, "\n");
m:=10;
skn(1, S(i, 1, 5, (3*i)+(Inc(m, i)*2))); sks(1, "\n");
skn(1, m); sks(1, "\n");
i:=3;
Swap(i, w[i]);
skn(1, i); sks(1, "\n");
skn(1, w[1]); sks(1, "\n");
skn(1, w[2]); sks(1, "\n");
skn(1, w[3]); sks(1, "\n");
skn(1, w[4]); sks(1, "\n");
skn(1, w[5]); sks(1, "\n");
skn(1, w[6]); sks(1, "\n");
skn(1, w[7]); sks(1, "\n");
skn(1, w[8]); sks(1, "\n");
skn(1, c); sks(1, "\n")
nelo
```

Output:

```
220 
6 
552 
20 
5014 
26 
10300 
54 
54310 
56 
60304 
62 
215 
25 
1 
3 
6 
1 
6 
10 
2 
4 
5 
62
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | rejected by the translator | tr | 98 lines, 9 procedures | 49 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:20: error: type of identifier 'x' in left part of assignment statement incompatible with type of assi`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:19: error: invalid use of identifier 'x' as expression operand`) | missed-rule: rule 1 (by-name list vok): 'fen d, e' used for by-name params (fen = string) instead of 'vok d,e; tek d,e' |
| [C_velm-s02](attempts/C_velm-s02.md) | wrong output | wrong | 87 lines, 9 procedures | printed 24 numbers, 11 of 24 right; first wrong: #1 is 5.28483e+08, expected 220 | algorithm: task says all variables are 0 at the start; the program never sets c, j, k, m, v (corrected after re-check) |
| [C_velm-s03](attempts/C_velm-s03.md) | rejected by the translator | tr | 71 lines | rejected by the Velm translator: `line 63: ';' or 'nelo' expected, found ')'` | syntax: line 63: ';' or 'nelo' expected, found ')' |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | tr → ran×3 → ok → final ok | 59 lines, 8 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 66 lines, 8 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ran×3 → ok → final ok | 61 lines, 8 procedures | none found by the automatic checks |  |
