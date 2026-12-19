# H1 Stack machine × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 21 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s02](attempts/C_spec_full-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 144 lines, 4 procedures.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```algol
begin
  integer array P[0:169], M[0:63], S[0:10000], R[0:10000];
  integer pc, sp, rp, steps, w, op, k, a, b, c, i, n, t, pos;

  procedure row(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9);
    value a0, a1, a2, a3, a4, a5, a6, a7, a8, a9;
    integer a0, a1, a2, a3, a4, a5, a6, a7, a8, a9;
  begin
    P[pos] := a0; P[pos+1] := a1; P[pos+2] := a2; P[pos+3] := a3;
    P[pos+4] := a4; P[pos+5] := a5; P[pos+6] := a6; P[pos+7] := a7;
    P[pos+8] := a8; P[pos+9] := a9;
    pos := pos + 10
  end;

  procedure push(v); value v; integer v;
  begin
    S[sp] := v;
    sp := sp + 1
  end;

  integer procedure pop;
  begin
    sp := sp - 1;
    pop := S[sp]
  end;

  procedure print(v); value v; integer v;
  begin
    outinteger(1, v);
    outstring(1, "\n")
  end;

  switch ins := Lpush, Ladd, Lsub, Lmul, Ldiv, Lmod, Ldup, Lswap,
    Lload, Lstore, Lloadx, Lstorex, Ljmp, Ljz, Llt, Lprint,
    Lcall, Lret, Lhalt, Ldot, Lfma, Lrev, Lmix;

  pos := 0;
  row(1007,10031,1000,10030,9030,1012,15000,14024,9031,1037);
  row(4000,1011,2000,1101,6000,10031,9030,9031,12000,9030);
  row(1001,2000,10030,13004,1000,10030,9030,1012,15000,14045);
  row(9030,1012,2000,9030,11000,1002,4000,9030,3000,12000);
  row(9030,1001,2000,10030,13026,1000,1012,1012,20000,16000);
  row(1000,1012,22000,1000,1012,1012,20000,16000,1000,11000);
  row(1011,11000,17142,16000,1005,11000,1006,11000,4000,1007);
  row(11000,1003,2000,17142,16000,1014,17152,16000,1009,17152);
  row(16000,1000,10040,1001,10030,9030,1010,15000,14116,1001);
  row(10041,9041,9030,1001,2000,15000,14111,9040,9030,9041);
  row(4000,9041,2000,1007,21000,10040,9041,1001,2000,10041);
  row(13091,9030,1001,2000,10030,13085,9040,16000,9040,9030);
  row(1003,11000,23000,16000,9040,1007,5000,16000,1000,9040);
  row(3000,1009,5000,16000,1003,1000,1002,3000,9040,23000);
  row(16000,19000,7000,14150,7000,10050,6000,9050,8000,13142);
  row(3000,18000,7000,14162,7000,7000,1001,3000,17152,8000);
  row(21000,18000,1001,2000,18000,0,0,0,0,0);

  for i := 0 step 1 until 63 do M[i] := 0;
  pc := 0; sp := 0; rp := 0; steps := 0;

next:
  w := P[pc];
  pc := pc + 1;
  steps := steps + 1;
  op := w % 1000;
  k := w - 1000 * op;
  go to ins[op];

Lpush:
  push(k); go to next;
Ladd:
  b := pop; a := pop; push(a + b); go to next;
Lsub:
  b := pop; a := pop; push(a - b); go to next;
Lmul:
  b := pop; a := pop; push(a * b); go to next;
Ldiv:
  b := pop; a := pop; push(a % b); go to next;
Lmod:
  b := pop; a := pop;
  t := a - (a % b) * b;
  if t < 0 then t := t + b;
  push(t); go to next;
Ldup:
  a := pop; push(a); push(a); go to next;
Lswap:
  b := pop; a := pop; push(b); push(a); go to next;
Lload:
  push(M[k]); go to next;
Lstore:
  M[k] := pop; go to next;
Lloadx:
  a := pop; push(M[a]); go to next;
Lstorex:
  b := pop; a := pop; M[a] := b; go to next;
Ljmp:
  pc := k; go to next;
Ljz:
  a := pop;
  if a = 0 then pc := k;
  go to next;
Llt:
  b := pop; a := pop;
  push(if a < b then 1 else 0);
  go to next;
Lprint:
  a := pop; print(a); go to next;
Lcall:
  R[rp] := pc; rp := rp + 1; pc := k; go to next;
Lret:
  rp := rp - 1; pc := R[rp]; go to next;
Ldot:
  n := pop; b := pop; a := pop;
  t := 0;
  for i := 0 step 1 until n - 1 do t := t + M[a+i] * M[b+i];
  push(t); go to next;
Lfma:
  begin
    real x, y, z, v;
    z := pop; y := pop; x := pop;
    v := x * y + z;
    v := v - 10007.0 * entier(v / 10007.0);
    if v < 0 then v := v + 10007.0;
    if v >= 10007.0 then v := v - 10007.0;
    push(v)
  end;
  go to next;
Lrev:
  n := pop; a := pop;
  for i := 0 step 1 until n % 2 - 1 do
  begin
    t := M[a+i];
    M[a+i] := M[a+n-1-i];
    M[a+n-1-i] := t
  end;
  go to next;
Lmix:
  c := pop; b := pop; a := pop;
  push(3 * a + 2 * b - 5 * c);
  go to next;

Lhalt:
  print(steps);
  for i := 0 step 1 until 15 do print(M[i])
end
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
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 176 lines, 4 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 144 lines, 4 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 152 lines, 5 procedures | none found by the automatic checks |  |
