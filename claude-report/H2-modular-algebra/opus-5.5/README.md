# H2 Modular algebra × Opus 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 5/5 |  | – | 31 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s04](attempts/C_spec_full-s04.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 184 lines, 6 procedures.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```algol
begin
  integer p, i, j, k, t, s, tr, det, df, dg;
  integer array A, LU[1:6,1:6], b, e, sol[1:6];
  integer array P[0:9], U[0:4], V[0:5], f, g[0:5], W[0:9];

  integer procedure md(x); value x; integer x;
  begin
    integer r;
    r := x - (x % p) * p;
    if r < 0 then r := r + p;
    md := r
  end md;

  integer procedure inv(x); value x; integer x;
  begin
    integer r, q, n, h;
    r := 1; q := md(x); n := p - 2;
  loop:
    if n > 0 then
    begin
      h := n % 2;
      if n - 2 * h = 1 then r := md(r * q);
      q := md(q * q);
      n := h;
      goto loop
    end;
    inv := r
  end inv;

  procedure print(n); value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end print;

  procedure solve(rhs, z); integer array rhs, z;
  begin
    integer i, j, s;
    integer array y[1:6];
    for i := 1 step 1 until 6 do
    begin
      s := rhs[i];
      for j := 1 step 1 until i - 1 do
        s := md(s - LU[i,j] * y[j]);
      y[i] := s
    end;
    for i := 6 step -1 until 1 do
    begin
      s := y[i];
      for j := i + 1 step 1 until 6 do
        s := md(s - LU[i,j] * z[j]);
      z[i] := md(s * inv(LU[i,i]))
    end
  end solve;

  procedure mullin(a, d, r); value d, r;
    integer array a; integer d, r;
  comment multiplies a, of degree d, by the polynomial x + r;
  begin
    integer k;
    a[d+1] := 0;
    for k := d + 1 step -1 until 1 do
      a[k] := md(a[k-1] + r * a[k]);
    a[0] := md(r * a[0])
  end mullin;

  procedure polyrem(a, da, c, dc); value da, dc;
    integer array a, c; integer da, dc;
  comment replaces a by its remainder on division by c;
  begin
    integer k, j, q, h;
    h := inv(c[dc]);
    for k := da step -1 until dc do
    begin
      q := md(a[k] * h);
      for j := 0 step 1 until dc do
        a[k-dc+j] := md(a[k-dc+j] - q * c[j])
    end
  end polyrem;

  p := 32003;

  t := 12345;
  for i := 1 step 1 until 6 do
  begin
    for j := 1 step 1 until 6 do
    begin
      t := md(t * t + 7 * t + 3);
      A[i,j] := t;
      LU[i,j] := t
    end;
    b[i] := md(3 * i * i + 7 * i + 1)
  end;

  for k := 1 step 1 until 5 do
  begin
    t := inv(LU[k,k]);
    for i := k + 1 step 1 until 6 do
    begin
      LU[i,k] := md(LU[i,k] * t);
      for j := k + 1 step 1 until 6 do
        LU[i,j] := md(LU[i,j] - LU[i,k] * LU[k,j])
    end
  end;

  det := 1;
  for i := 1 step 1 until 6 do det := md(det * LU[i,i]);
  print(det);

  solve(b, sol);
  for i := 1 step 1 until 6 do print(sol[i]);

  for j := 1 step 1 until 6 do
  begin
    for i := 1 step 1 until 6 do e[i] := 0;
    e[j] := 1;
    solve(e, sol);
    print(sol[1])
  end;

  tr := 0; s := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      t := 0;
      for k := 1 step 1 until 6 do
        t := md(t + A[i,k] * A[k,j]);
      s := md(s + t);
      if i = j then tr := md(tr + t)
    end;
  print(tr);
  print(s);

  for i := 1 step 1 until 6 do print(LU[i,i]);

  for t := 0 step 1 until 9 do
    P[t] := md(29 * t * t * t + 17 * t + 5);

  U[0] := md(-3); U[1] := 1;
  mullin(U, 1, 7);
  mullin(U, 2, -12);
  mullin(U, 3, 4);

  V[0] := 9; V[1] := 5; V[2] := 1;
  mullin(V, 2, -3);
  mullin(V, 3, -12);
  mullin(V, 4, -2);

  polyrem(P, 9, U, 4);
  for i := 0 step 1 until 3 do print(P[i]);

  for i := 0 step 1 until 5 do f[i] := V[i];
  for i := 0 step 1 until 4 do g[i] := U[i];
  g[5] := 0;
  df := 5; dg := 4;
again:
  polyrem(f, df, g, dg);
  df := 5;
scan:
  if df >= 0 then
  begin
    if f[df] = 0 then
    begin
      df := df - 1;
      goto scan
    end
  end;
  for i := 0 step 1 until 5 do
  begin
    t := f[i]; f[i] := g[i]; g[i] := t
  end;
  t := df; df := dg; dg := t;
  if dg >= 0 then goto again;
  t := inv(f[df]);
  print(md(f[0] * t));
  print(md(f[1] * t));

  for i := 0 step 1 until 9 do W[i] := 0;
  for i := 0 step 1 until 4 do
    for j := 0 step 1 until 5 do
      W[i+j] := md(W[i+j] + U[i] * V[j]);
  for i := 0 step 1 until 9 do print(W[i])
end
```

Output:

```
26900 
27141 
17936 
28075 
8942 
23418 
31100 
18962 
10874 
15853 
31490 
6811 
3072 
10032 
567 
23151 
20438 
18796 
25190 
28821 
9121 
22200 
28370 
9775 
30471 
36 
31988 
18879 
27403 
5657 
30364 
7958 
2120 
1333 
31940 
31987 
1
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 191 lines, 5 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 191 lines, 6 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 189 lines, 5 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s04](attempts/C_spec_full-s04.md) | correct | ok | 184 lines, 6 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s05](attempts/C_spec_full-s05.md) | correct | ok | 195 lines, 4 procedures | none found by the automatic checks |  |
