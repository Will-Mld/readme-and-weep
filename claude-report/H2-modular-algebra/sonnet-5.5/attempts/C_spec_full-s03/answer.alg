begin
  integer p, i, j, k, t, x, det, f, s, tr, da, db, iv, tmp;
  integer array A[1:6,1:6], M[1:6,1:13], d[1:6];
  integer array P[0:9], U[0:9], V[0:9], R[0:9], G[0:9], H[0:9], W[0:9];

  integer procedure md(a); value a; integer a;
  begin
    integer r;
    r := a - (a % p) * p;
    if r < 0 then r := r + p;
    md := r
  end md;

  integer procedure inv(a); value a; integer a;
  begin
    integer r, e, q;
    r := 1; q := a; e := p - 2;
  again:
    if e > 0 then
    begin
      if e - (e % 2) * 2 = 1 then r := md(r * q);
      q := md(q * q);
      e := e % 2;
      go to again
    end;
    inv := r
  end inv;

  integer procedure deg(q); integer array q;
  begin
    integer n, res;
    res := -1;
    for n := 0 step 1 until 9 do
      if q[n] != 0 then res := n;
    deg := res
  end deg;

  procedure lin(q, c); value c; integer c; integer array q;
  begin
    integer n;
    for n := 9 step -1 until 1 do
      q[n] := md(q[n-1] + md(c) * q[n]);
    q[0] := md(md(c) * q[0])
  end lin;

  procedure out(n); value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end out;

  p := 32003;

  comment matrix;
  x := 12345;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      x := md(md(x * x) + 7 * x + 3);
      A[i,j] := x
    end;

  for i := 1 step 1 until 6 do
  begin
    for j := 1 step 1 until 13 do M[i,j] := 0;
    for j := 1 step 1 until 6 do M[i,j] := A[i,j];
    M[i,7] := md(3 * i * i + 7 * i + 1);
    M[i,7+i] := 1
  end;

  det := 1;
  for k := 1 step 1 until 6 do
  begin
    d[k] := M[k,k];
    det := md(det * d[k]);
    iv := inv(d[k]);
    for i := k + 1 step 1 until 6 do
    begin
      f := md(M[i,k] * iv);
      for j := 1 step 1 until 13 do
        M[i,j] := md(M[i,j] - md(f * M[k,j]))
    end
  end;

  for k := 6 step -1 until 1 do
  begin
    iv := inv(M[k,k]);
    for j := 1 step 1 until 13 do M[k,j] := md(M[k,j] * iv);
    for i := 1 step 1 until k - 1 do
    begin
      f := M[i,k];
      for j := 1 step 1 until 13 do
        M[i,j] := md(M[i,j] - md(f * M[k,j]))
    end
  end;

  out(det);
  for i := 1 step 1 until 6 do out(M[i,7]);
  for j := 8 step 1 until 13 do out(M[1,j]);

  tr := 0; s := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      f := 0;
      for k := 1 step 1 until 6 do
        f := md(f + md(A[i,k] * A[k,j]));
      s := md(s + f);
      if i = j then tr := md(tr + f)
    end;
  out(tr);
  out(s);
  for i := 1 step 1 until 6 do out(d[i]);

  comment polynomials;
  for t := 0 step 1 until 9 do
  begin
    P[t] := md(29 * t * t * t + 17 * t + 5);
    R[t] := P[t];
    U[t] := 0;
    V[t] := 0
  end;

  U[0] := 1;
  lin(U, -3);
  lin(U, 7);
  lin(U, -12);
  lin(U, 4);

  V[0] := 1;
  lin(V, -3);
  lin(V, -12);
  lin(V, -2);
  for k := 9 step -1 until 0 do
  begin
    f := md(9 * V[k]);
    if k >= 1 then f := md(f + md(5 * V[k-1]));
    if k >= 2 then f := md(f + V[k-2]);
    V[k] := f
  end;

  for k := 9 step -1 until 4 do
  begin
    f := R[k];
    for j := 0 step 1 until 4 do
      R[k-4+j] := md(R[k-4+j] - md(f * U[j]))
  end;
  for k := 0 step 1 until 3 do out(R[k]);

  for k := 0 step 1 until 9 do
  begin
    G[k] := U[k];
    H[k] := V[k]
  end;
  da := deg(G);
  db := deg(H);

euclid:
  if db >= 0 then
  begin
    iv := inv(H[db]);
  reduce:
    if da >= db then
    begin
      f := md(G[da] * iv);
      for j := 0 step 1 until db do
        G[da-db+j] := md(G[da-db+j] - md(f * H[j]));
      da := deg(G);
      go to reduce
    end;
    for k := 0 step 1 until 9 do
    begin
      tmp := G[k];
      G[k] := H[k];
      H[k] := tmp
    end;
    tmp := da;
    da := db;
    db := tmp;
    go to euclid
  end;

  iv := inv(G[da]);
  out(md(G[0] * iv));
  out(md(G[1] * iv));

  for k := 0 step 1 until 9 do W[k] := 0;
  for i := 0 step 1 until 4 do
    for j := 0 step 1 until 5 do
      W[i+j] := md(W[i+j] + md(U[i] * V[j]));
  for k := 0 step 1 until 9 do out(W[k])
end
