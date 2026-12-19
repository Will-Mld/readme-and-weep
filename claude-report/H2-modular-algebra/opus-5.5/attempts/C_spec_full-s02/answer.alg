begin
  integer p, i, j, k, c, s, t, x, w, df, dg, det;
  integer array a[1:6,1:6], m[1:6,1:13], y[1:6,1:13];
  integer array u, v, f, g, h[0:9];

  integer procedure md(n); value n; integer n;
  begin
    integer r;
    r := n - (n % p) * p;
    if r < 0 then r := r + p;
    md := r
  end;

  integer procedure inv(n); value n; integer n;
  begin
    integer r, e, b;
    r := 1;
    b := md(n);
    e := p - 2;
  again:
    if e > 0 then
    begin
      if e - (e % 2) * 2 = 1 then r := md(r * b);
      b := md(b * b);
      e := e % 2;
      goto again
    end;
    inv := r
  end;

  procedure print(n); value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end;

  procedure mullin(q, d, r); value d, r; integer d, r; integer array q;
  comment multiply q, of degree d, by (x + r) in place;
  begin
    integer n;
    for n := d + 1 step -1 until 1 do
      q[n] := md(q[n-1] + md(r * q[n]));
    q[0] := md(r * q[0])
  end;

  procedure polyrem(q, dq, r, dr); value dq, dr; integer dq, dr;
  integer array q, r;
  comment replace q by its remainder on division by r;
  begin
    integer n, l, z, li;
    li := inv(r[dr]);
    for n := dq step -1 until dr do
    begin
      z := md(q[n] * li);
      for l := 0 step 1 until dr do
        q[n-dr+l] := md(q[n-dr+l] - z * r[l])
    end
  end;

  integer procedure degree(q, d); value d; integer d; integer array q;
  begin
    integer n, l;
    n := -1;
    for l := 0 step 1 until d do
      if q[l] != 0 then n := l;
    degree := n
  end;

  p := 32003;

  comment build the matrix and the augmented system;
  x := 12345;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      x := md(x * x + 7 * x + 3);
      a[i,j] := x;
      m[i,j] := x
    end;
  for i := 1 step 1 until 6 do
  begin
    m[i,7] := md(3 * i * i + 7 * i + 1);
    for j := 1 step 1 until 6 do
      m[i,7+j] := if i = j then 1 else 0
  end;

  comment elimination without row exchanges;
  det := 1;
  for k := 1 step 1 until 6 do
  begin
    det := md(det * m[k,k]);
    w := inv(m[k,k]);
    for i := k + 1 step 1 until 6 do
    begin
      t := md(m[i,k] * w);
      for j := k step 1 until 13 do
        m[i,j] := md(m[i,j] - t * m[k,j])
    end
  end;

  comment back substitution for all right hand sides;
  for i := 6 step -1 until 1 do
  begin
    w := inv(m[i,i]);
    for c := 7 step 1 until 13 do
    begin
      s := m[i,c];
      for j := i + 1 step 1 until 6 do
        s := md(s - m[i,j] * y[j,c]);
      y[i,c] := md(s * w)
    end
  end;

  print(det);
  for i := 1 step 1 until 6 do print(y[i,7]);
  for j := 1 step 1 until 6 do print(y[1,7+j]);

  comment trace and sum of entries of A*A;
  t := 0;
  w := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      s := 0;
      for k := 1 step 1 until 6 do
        s := md(s + a[i,k] * a[k,j]);
      w := md(w + s);
      if i = j then t := md(t + s)
    end;
  print(t);
  print(w);

  for i := 1 step 1 until 6 do print(m[i,i]);

  comment polynomials;
  for i := 0 step 1 until 9 do
  begin
    u[i] := 0;
    v[i] := 0;
    h[i] := 0;
    g[i] := 0;
    f[i] := md(29 * i * i * i + 17 * i + 5)
  end;
  u[0] := 1;
  mullin(u, 0, -3);
  mullin(u, 1, 7);
  mullin(u, 2, -12);
  mullin(u, 3, 4);
  v[0] := 9;
  v[1] := 5;
  v[2] := 1;
  mullin(v, 2, -3);
  mullin(v, 3, -12);
  mullin(v, 4, -2);

  polyrem(f, 9, u, 4);
  for i := 0 step 1 until 3 do print(f[i]);

  comment Euclid's algorithm;
  for i := 0 step 1 until 9 do
  begin
    f[i] := v[i];
    g[i] := u[i]
  end;
  df := 5;
  dg := 4;
euclid:
  polyrem(f, df, g, dg);
  k := degree(f, dg - 1);
  if k >= 0 then
  begin
    for i := 0 step 1 until 9 do
    begin
      t := f[i];
      f[i] := g[i];
      g[i] := t
    end;
    df := dg;
    dg := k;
    goto euclid
  end;
  w := inv(g[dg]);
  print(md(g[0] * w));
  print(md(g[1] * w));

  for i := 0 step 1 until 4 do
    for j := 0 step 1 until 5 do
      h[i+j] := md(h[i+j] + u[i] * v[j]);
  for i := 0 step 1 until 9 do print(h[i])
end
