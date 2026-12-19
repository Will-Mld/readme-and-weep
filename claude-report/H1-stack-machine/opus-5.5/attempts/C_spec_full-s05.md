# H1 Stack machine · Opus 5.5 · C_spec_full · sample 5

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s05.reasoning.md) · [Program files](C_spec_full-s05/)

**Result:** correct · time 31 s · 3,954 output tokens

Condition C: full Revised Report + notes. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 221 lines, 5 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s05/answer.alg)

```algol
begin
  integer array P[0:164], M[0:63], S[0:2000], R[0:2000];
  integer pc, sp, rp, steps, w, op, k, a, b, c, i, n, t, lp;

  procedure L(p1, p2, p3, p4, p5);
    value p1, p2, p3, p4, p5;
    integer p1, p2, p3, p4, p5;
  begin
    P[lp] := p1;
    P[lp+1] := p2;
    P[lp+2] := p3;
    P[lp+3] := p4;
    P[lp+4] := p5;
    lp := lp + 5
  end L;

  procedure push(x);
    value x;
    integer x;
  begin
    sp := sp + 1;
    S[sp] := x
  end push;

  integer procedure pop;
  begin
    pop := S[sp];
    sp := sp - 1
  end pop;

  integer procedure modulo(x, m);
    value x, m;
    integer x, m;
  begin
    integer q;
    q := x - (x % m) * m;
    if q < 0 then q := q + m;
    modulo := q
  end modulo;

  procedure line(x);
    value x;
    integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end line;

  switch sw := I1, I2, I3, I4, I5, I6, I7, I8, I9, I10, I11, I12,
    I13, I14, I15, I16, I17, I18, I19, I20, I21, I22, I23;

  lp := 0;
  L(1007, 10031, 1000, 10030, 9030);
  L(1012, 15000, 14024, 9031, 1037);
  L(4000, 1011, 2000, 1101, 6000);
  L(10031, 9030, 9031, 12000, 9030);
  L(1001, 2000, 10030, 13004, 1000);
  L(10030, 9030, 1012, 15000, 14045);
  L(9030, 1012, 2000, 9030, 11000);
  L(1002, 4000, 9030, 3000, 12000);
  L(9030, 1001, 2000, 10030, 13026);
  L(1000, 1012, 1012, 20000, 16000);
  L(1000, 1012, 22000, 1000, 1012);
  L(1012, 20000, 16000, 1000, 11000);
  L(1011, 11000, 17142, 16000, 1005);
  L(11000, 1006, 11000, 4000, 1007);
  L(11000, 1003, 2000, 17142, 16000);
  L(1014, 17152, 16000, 1009, 17152);
  L(16000, 1000, 10040, 1001, 10030);
  L(9030, 1010, 15000, 14116, 1001);
  L(10041, 9041, 9030, 1001, 2000);
  L(15000, 14111, 9040, 9030, 9041);
  L(4000, 9041, 2000, 1007, 21000);
  L(10040, 9041, 1001, 2000, 10041);
  L(13091, 9030, 1001, 2000, 10030);
  L(13085, 9040, 16000, 9040, 9030);
  L(1003, 11000, 23000, 16000, 9040);
  L(1007, 5000, 16000, 1000, 9040);
  L(3000, 1009, 5000, 16000, 1003);
  L(1000, 1002, 3000, 9040, 23000);
  L(16000, 19000, 7000, 14150, 7000);
  L(10050, 6000, 9050, 8000, 13142);
  L(3000, 18000, 7000, 14162, 7000);
  L(7000, 1001, 3000, 17152, 8000);
  L(21000, 18000, 1001, 2000, 18000);

  for i := 0 step 1 until 63 do M[i] := 0;
  pc := 0;
  sp := 0;
  rp := 0;
  steps := 0;

next:
  w := P[pc];
  pc := pc + 1;
  steps := steps + 1;
  op := w % 1000;
  k := w - 1000 * op;
  goto sw[op];

I1:
  push(k);
  goto next;
I2:
  b := pop;
  a := pop;
  push(a + b);
  goto next;
I3:
  b := pop;
  a := pop;
  push(a - b);
  goto next;
I4:
  b := pop;
  a := pop;
  push(a * b);
  goto next;
I5:
  b := pop;
  a := pop;
  push(a % b);
  goto next;
I6:
  b := pop;
  a := pop;
  push(modulo(a, b));
  goto next;
I7:
  a := S[sp];
  push(a);
  goto next;
I8:
  b := pop;
  a := pop;
  push(b);
  push(a);
  goto next;
I9:
  push(M[k]);
  goto next;
I10:
  a := pop;
  M[k] := a;
  goto next;
I11:
  a := pop;
  push(M[a]);
  goto next;
I12:
  b := pop;
  a := pop;
  M[a] := b;
  goto next;
I13:
  pc := k;
  goto next;
I14:
  a := pop;
  if a = 0 then pc := k;
  goto next;
I15:
  b := pop;
  a := pop;
  if a < b then push(1) else push(0);
  goto next;
I16:
  a := pop;
  line(a);
  goto next;
I17:
  rp := rp + 1;
  R[rp] := pc;
  pc := k;
  goto next;
I18:
  pc := R[rp];
  rp := rp - 1;
  goto next;
I20:
  n := pop;
  b := pop;
  a := pop;
  t := 0;
  for i := 0 step 1 until n - 1 do
    t := t + M[a+i] * M[b+i];
  push(t);
  goto next;
I21:
  c := pop;
  b := pop;
  a := pop;
  t := modulo(a, 10007) * modulo(b, 10007);
  t := modulo(t, 10007) + modulo(c, 10007);
  push(modulo(t, 10007));
  goto next;
I22:
  n := pop;
  a := pop;
  b := a + n - 1;
  for i := 1 step 1 until n % 2 do
  begin
    t := M[a];
    M[a] := M[b];
    M[b] := t;
    a := a + 1;
    b := b - 1
  end;
  goto next;
I23:
  c := pop;
  b := pop;
  a := pop;
  push(3 * a + 2 * b - 5 * c);
  goto next;

I19:
  line(steps);
  for i := 0 step 1 until 15 do line(M[i])
end
```

Program output:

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


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The program below is a direct interpreter for the stack machine. The words are loaded five at a time, and each instruction is dispatched through a switch. I traced the jump targets by hand against the word positions, but I haven't compiled or run it.

```algol
begin
  integer array P[0:164], M[0:63], S[0:2000], R[0:2000];
  integer pc, sp, rp, steps, w, op, k, a, b, c, i, n, t, lp;

  procedure L(p1, p2, p3, p4, p5);
    value p1, p2, p3, p4, p5;
    integer p1, p2, p3, p4, p5;
  begin
    P[lp] := p1;
    P[lp+1] := p2;
    P[lp+2] := p3;
    P[lp+3] := p4;
    P[lp+4] := p5;
    lp := lp + 5
  end L;

  procedure push(x);
    value x;
    integer x;
  begin
    sp := sp + 1;
    S[sp] := x
  end push;

  integer procedure pop;
  begin
    pop := S[sp];
    sp := sp - 1
  end pop;

  integer procedure modulo(x, m);
    value x, m;
    integer x, m;
  begin
    integer q;
    q := x - (x % m) * m;
    if q < 0 then q := q + m;
    modulo := q
  end modulo;

  procedure line(x);
    value x;
    integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end line;

  switch sw := I1, I2, I3, I4, I5, I6, I7, I8, I9, I10, I11, I12,
    I13, I14, I15, I16, I17, I18, I19, I20, I21, I22, I23;

  lp := 0;
  L(1007, 10031, 1000, 10030, 9030);
  L(1012, 15000, 14024, 9031, 1037);
  L(4000, 1011, 2000, 1101, 6000);
  L(10031, 9030, 9031, 12000, 9030);
  L(1001, 2000, 10030, 13004, 1000);
  L(10030, 9030, 1012, 15000, 14045);
  L(9030, 1012, 2000, 9030, 11000);
  L(1002, 4000, 9030, 3000, 12000);
  L(9030, 1001, 2000, 10030, 13026);
  L(1000, 1012, 1012, 20000, 16000);
  L(1000, 1012, 22000, 1000, 1012);
  L(1012, 20000, 16000, 1000, 11000);
  L(1011, 11000, 17142, 16000, 1005);
  L(11000, 1006, 11000, 4000, 1007);
  L(11000, 1003, 2000, 17142, 16000);
  L(1014, 17152, 16000, 1009, 17152);
  L(16000, 1000, 10040, 1001, 10030);
  L(9030, 1010, 15000, 14116, 1001);
  L(10041, 9041, 9030, 1001, 2000);
  L(15000, 14111, 9040, 9030, 9041);
  L(4000, 9041, 2000, 1007, 21000);
  L(10040, 9041, 1001, 2000, 10041);
  L(13091, 9030, 1001, 2000, 10030);
  L(13085, 9040, 16000, 9040, 9030);
  L(1003, 11000, 23000, 16000, 9040);
  L(1007, 5000, 16000, 1000, 9040);
  L(3000, 1009, 5000, 16000, 1003);
  L(1000, 1002, 3000, 9040, 23000);
  L(16000, 19000, 7000, 14150, 7000);
  L(10050, 6000, 9050, 8000, 13142);
  L(3000, 18000, 7000, 14162, 7000);
  L(7000, 1001, 3000, 17152, 8000);
  L(21000, 18000, 1001, 2000, 18000);

  for i := 0 step 1 until 63 do M[i] := 0;
  pc := 0;
  sp := 0;
  rp := 0;
  steps := 0;

next:
  w := P[pc];
  pc := pc + 1;
  steps := steps + 1;
  op := w % 1000;
  k := w - 1000 * op;
  goto sw[op];

I1:
  push(k);
  goto next;
I2:
  b := pop;
  a := pop;
  push(a + b);
  goto next;
I3:
  b := pop;
  a := pop;
  push(a - b);
  goto next;
I4:
  b := pop;
  a := pop;
  push(a * b);
  goto next;
I5:
  b := pop;
  a := pop;
  push(a % b);
  goto next;
I6:
  b := pop;
  a := pop;
  push(modulo(a, b));
  goto next;
I7:
  a := S[sp];
  push(a);
  goto next;
I8:
  b := pop;
  a := pop;
  push(b);
  push(a);
  goto next;
I9:
  push(M[k]);
  goto next;
I10:
  a := pop;
  M[k] := a;
  goto next;
I11:
  a := pop;
  push(M[a]);
  goto next;
I12:
  b := pop;
  a := pop;
  M[a] := b;
  goto next;
I13:
  pc := k;
  goto next;
I14:
  a := pop;
  if a = 0 then pc := k;
  goto next;
I15:
  b := pop;
  a := pop;
  if a < b then push(1) else push(0);
  goto next;
I16:
  a := pop;
  line(a);
  goto next;
I17:
  rp := rp + 1;
  R[rp] := pc;
  pc := k;
  goto next;
I18:
  pc := R[rp];
  rp := rp - 1;
  goto next;
I20:
  n := pop;
  b := pop;
  a := pop;
  t := 0;
  for i := 0 step 1 until n - 1 do
    t := t + M[a+i] * M[b+i];
  push(t);
  goto next;
I21:
  c := pop;
  b := pop;
  a := pop;
  t := modulo(a, 10007) * modulo(b, 10007);
  t := modulo(t, 10007) + modulo(c, 10007);
  push(modulo(t, 10007));
  goto next;
I22:
  n := pop;
  a := pop;
  b := a + n - 1;
  for i := 1 step 1 until n % 2 do
  begin
    t := M[a];
    M[a] := M[b];
    M[b] := t;
    a := a + 1;
    b := b - 1
  end;
  goto next;
I23:
  c := pop;
  b := pop;
  a := pop;
  push(3 * a + 2 * b - 5 * c);
  goto next;

I19:
  line(steps);
  for i := 0 step 1 until 15 do line(M[i])
end
```
````

</details>
