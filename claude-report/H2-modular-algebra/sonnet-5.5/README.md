# H2 Modular algebra × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 24 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s02](attempts/C_spec_full-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 176 lines, 5 procedures.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer p, i, j, k, t, x, det, q, s, tr, df, dg, d, lead;
  integer array A[1:6,1:6], C[1:6,1:6], M[1:6,1:13], diag[1:6];
  integer array P[0:9], U[0:9], V[0:9], R[0:9], F[0:9], G[0:9], W[0:9];

  integer procedure md(a); value a; integer a;
  begin
    integer r;
    r := a - (a % p) * p;
    if r < 0 then r := r + p;
    md := r
  end md;

  integer procedure inv(a); value a; integer a;
  begin
    integer r, e, base;
    r := 1;
    base := a;
    e := p - 2;
    for e := e while e > 0 do
    begin
      if e - (e % 2) * 2 = 1 then r := md(r * base);
      base := md(base * base);
      e := e % 2
    end;
    inv := r
  end inv;

  procedure out(n); value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end out;

  procedure mulq(a, c0, c1, c2); value c0, c1, c2;
    integer array a; integer c0, c1, c2;
  begin
    integer n, sum;
    for n := 9 step -1 until 0 do
    begin
      sum := md(a[n] * md(c0));
      if n >= 1 then sum := md(sum + md(a[n-1] * md(c1)));
      if n >= 2 then sum := md(sum + md(a[n-2] * md(c2)));
      a[n] := sum
    end
  end mulq;

  integer procedure degree(a); integer array a;
  begin
    integer n, h;
    h := -1;
    for n := 0 step 1 until 9 do
      if a[n] != 0 then h := n;
    degree := h
  end degree;

  p := 32003;

  comment build the matrix and the augmented system;
  x := 12345;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      x := md(md(x * x) + md(7 * x) + 3);
      A[i,j] := x;
      M[i,j] := x
    end;
  for i := 1 step 1 until 6 do
  begin
    M[i,7] := md(3 * i * i + 7 * i + 1);
    for j := 1 step 1 until 6 do
      M[i,7+j] := if i = j then 1 else 0
  end;

  det := 1;
  for k := 1 step 1 until 6 do
  begin
    diag[k] := M[k,k];
    det := md(det * M[k,k]);
    q := inv(M[k,k]);
    for j := 1 step 1 until 13 do
      M[k,j] := md(M[k,j] * q);
    for i := 1 step 1 until 6 do
      if i != k then
      begin
        s := M[i,k];
        for j := 1 step 1 until 13 do
          M[i,j] := md(M[i,j] - md(s * M[k,j]))
      end
  end;

  out(det);
  for i := 1 step 1 until 6 do out(M[i,7]);
  for j := 8 step 1 until 13 do out(M[1,j]);

  tr := 0;
  s := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      C[i,j] := 0;
      for k := 1 step 1 until 6 do
        C[i,j] := md(C[i,j] + md(A[i,k] * A[k,j]));
      s := md(s + C[i,j]);
      if i = j then tr := md(tr + C[i,j])
    end;
  out(tr);
  out(s);
  for i := 1 step 1 until 6 do out(diag[i]);

  comment polynomials;
  for t := 0 step 1 until 9 do
  begin
    P[t] := md(29 * t * t * t + 17 * t + 5);
    U[t] := 0;
    V[t] := 0;
    W[t] := 0
  end;
  U[0] := 1;
  V[0] := 1;
  mulq(U, -3, 1, 0);
  mulq(U, 7, 1, 0);
  mulq(U, -12, 1, 0);
  mulq(U, 4, 1, 0);
  mulq(V, -3, 1, 0);
  mulq(V, -12, 1, 0);
  mulq(V, 9, 5, 1);
  mulq(V, -2, 1, 0);

  for t := 0 step 1 until 9 do R[t] := P[t];
  for k := 9 step -1 until 4 do
  begin
    q := R[k];
    for j := 0 step 1 until 4 do
      R[k-4+j] := md(R[k-4+j] - md(q * U[j]))
  end;
  for k := 0 step 1 until 3 do out(R[k]);

  comment Euclidean algorithm;
  for t := 0 step 1 until 9 do
  begin
    F[t] := U[t];
    G[t] := V[t]
  end;
next:
  dg := degree(G);
  if dg >= 0 then
  begin
    lead := inv(G[dg]);
    df := degree(F);
    for df := df while df >= dg do
    begin
      q := md(F[df] * lead);
      for j := 0 step 1 until dg do
        F[df-dg+j] := md(F[df-dg+j] - md(q * G[j]));
      df := degree(F)
    end;
    for t := 0 step 1 until 9 do
    begin
      d := F[t];
      F[t] := G[t];
      G[t] := d
    end;
    goto next
  end;
  df := degree(F);
  lead := inv(F[df]);
  out(md(F[0] * lead));
  out(md(F[1] * lead));

  for i := 0 step 1 until 4 do
    for j := 0 step 1 until 5 do
      W[i+j] := md(W[i+j] + md(U[i] * V[j]));
  for k := 0 step 1 until 9 do out(W[k])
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
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 214 lines, 5 procedures | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 176 lines, 5 procedures | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 193 lines, 5 procedures | none found by the automatic checks |  |
