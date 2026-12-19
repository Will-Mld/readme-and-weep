# H1 Stack machine × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 34 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 38 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 129 lines, 2 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek hup P[0:170], M[0:64], S[0:100000], R[0:100000];
  tek pc, sp, rp, n, w, op, k, a, b, c, i, t, sum, steps;
  ruz sw := Lpush, Ladd, Lsub, Lmul, Ldiv, Lmod, Ldup, Lswap,
            Lload, Lstore, Lloadx, Lstorex, Ljmp, Ljz, Llt, Lprint,
            Lcall, Lret, Lhalt, Ldot, Lfma, Lrev, Lmix;

  dov q(c0, c1, c2, c3, c4, c5, c6, c7, c8, c9);
    tek c0, c1, c2, c3, c4, c5, c6, c7, c8, c9;
  soru
    P[n] := c0; P[n+1] := c1; P[n+2] := c2; P[n+3] := c3; P[n+4] := c4;
    P[n+5] := c5; P[n+6] := c6; P[n+7] := c7; P[n+8] := c8; P[n+9] := c9;
    n := n + 10
  nelo;

  dov out(v); tek v;
  soru
    skn(1, v); sks(1, "\n")
  nelo;

  n := 0;
  q(1007,10031,1000,10030,9030,1012,15000,14024,9031,1037);
  q(4000,1011,2000,1101,6000,10031,9030,9031,12000,9030);
  q(1001,2000,10030,13004,1000,10030,9030,1012,15000,14045);
  q(9030,1012,2000,9030,11000,1002,4000,9030,3000,12000);
  q(9030,1001,2000,10030,13026,1000,1012,1012,20000,16000);
  q(1000,1012,22000,1000,1012,1012,20000,16000,1000,11000);
  q(1011,11000,17142,16000,1005,11000,1006,11000,4000,1007);
  q(11000,1003,2000,17142,16000,1014,17152,16000,1009,17152);
  q(16000,1000,10040,1001,10030,9030,1010,15000,14116,1001);
  q(10041,9041,9030,1001,2000,15000,14111,9040,9030,9041);
  q(4000,9041,2000,1007,21000,10040,9041,1001,2000,10041);
  q(13091,9030,1001,2000,10030,13085,9040,16000,9040,9030);
  q(1003,11000,23000,16000,9040,1007,5000,16000,1000,9040);
  q(3000,1009,5000,16000,1003,1000,1002,3000,9040,23000);
  q(16000,19000,7000,14150,7000,10050,6000,9050,8000,13142);
  q(3000,18000,7000,14162,7000,7000,1001,3000,17152,8000);
  q(21000,18000,1001,2000,18000,0,0,0,0,0);

  rax i := 0 jeb 1 gom 64 pul M[i] := 0;
  pc := 0; sp := 0; rp := 0; steps := 0;

next:
  w := P[pc];
  pc := pc + 1;
  steps := steps + 1;
  op := w % 1000;
  k := w - (1000 * op);
  zaq sw[op];

Lpush:
  S[sp] := k; sp := sp + 1; zaq next;
Ladd:
  sp := sp - 1; S[sp-1] := S[sp-1] + S[sp]; zaq next;
Lsub:
  sp := sp - 1; S[sp-1] := S[sp-1] - S[sp]; zaq next;
Lmul:
  sp := sp - 1; S[sp-1] := S[sp-1] * S[sp]; zaq next;
Ldiv:
  sp := sp - 1; S[sp-1] := S[sp-1] % S[sp]; zaq next;
Lmod:
  sp := sp - 1; a := S[sp-1]; b := S[sp];
  t := a - ((a % b) * b);
  kiv t < 0 dau t := t + b;
  S[sp-1] := t; zaq next;
Ldup:
  S[sp] := S[sp-1]; sp := sp + 1; zaq next;
Lswap:
  t := S[sp-1]; S[sp-1] := S[sp-2]; S[sp-2] := t; zaq next;
Lload:
  S[sp] := M[k]; sp := sp + 1; zaq next;
Lstore:
  sp := sp - 1; M[k] := S[sp]; zaq next;
Lloadx:
  a := S[sp-1]; S[sp-1] := M[a]; zaq next;
Lstorex:
  sp := sp - 2; a := S[sp]; M[a] := S[sp+1]; zaq next;
Ljmp:
  pc := k; zaq next;
Ljz:
  sp := sp - 1;
  kiv S[sp] = 0 dau pc := k;
  zaq next;
Llt:
  sp := sp - 1;
  S[sp-1] := kiv S[sp-1] < S[sp] dau 1 mez 0;
  zaq next;
Lprint:
  sp := sp - 1; out(S[sp]); zaq next;
Lcall:
  R[rp] := pc; rp := rp + 1; pc := k; zaq next;
Lret:
  rp := rp - 1; pc := R[rp]; zaq next;
Ldot:
  sp := sp - 2;
  c := S[sp+1]; b := S[sp]; a := S[sp-1];
  sum := 0;
  rax i := 0 jeb 1 gom c pul sum := sum + (M[a+i] * M[b+i]);
  S[sp-1] := sum;
  zaq next;
Lfma:
  sp := sp - 2;
  t := (S[sp-1] * S[sp]) + S[sp+1];
  t := t - ((t % 10007) * 10007);
  kiv t < 0 dau t := t + 10007;
  S[sp-1] := t;
  zaq next;
Lrev:
  sp := sp - 2;
  a := S[sp]; b := S[sp+1];
  rax i := 0 jeb 1 gom b % 2 pul
  soru
    c := ((a + b) - 1) - i;
    t := M[a+i];
    M[a+i] := M[c];
    M[c] := t
  nelo;
  zaq next;
Lmix:
  sp := sp - 2;
  a := S[sp-1]; b := S[sp]; c := S[sp+1];
  S[sp-1] := ((3 * a) + (2 * b)) - (5 * c);
  zaq next;

Lhalt:
  out(steps);
  rax i := 0 jeb 1 gom 16 pul out(M[i])
nelo
```

Output:

```
53372 
49200 
4 
30 
7314 
8351 
4259 
12677 
608 
-473 
-21290 
1893 
60 
45 
91 
24 
14 
11 
0 
27 
25 
85 
2 
68 
136 
3 
168 
47
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 129 lines, 2 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 150 lines, 4 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 137 lines, 4 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 67 lines, 4 procedures | 2 ALGOL word(s) written from memory instead of Velm (go) |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 88 lines, 4 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 83 lines, 3 procedures | none found by the automatic checks |  |
