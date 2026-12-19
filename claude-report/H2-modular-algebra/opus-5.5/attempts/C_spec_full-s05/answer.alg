begin
  integer p;
  integer array a[1:6,1:6], w[1:6,1:13], d[1:6], b[1:6];
  integer array c[0:9], u[0:5], v[0:5], f[0:5], g[0:5], h[0:9];
  integer i, j, k, x, q, det, tr, sum, s, df, dg, t;

  integer procedure md(z); value z; integer z;
  begin
    integer r;
    r := z - (z % p) * p;
    if r < 0 then r := r + p;
    md := r
  end md;

  integer procedure inv(z); value z; integer z;
  begin
    integer r, e, y, half;
    r := 1;
    y := md(z);
    e := p - 2;
  loop:
    if e > 0 then
    begin
      half := e % 2;
      if e - 2 * half = 1 then r := md(r * y);
      y := md(y * y);
      e := half;
      goto loop
    end;
    inv := r
  end inv;

  procedure out(z); value z; integer z;
  begin
    outinteger(1, z);
    outstring(1, "\n")
  end out;

  comment multiply polynomial y of degree n by (x + r) in place;
  procedure mull(y, n, r); value n, r; integer n, r; integer array y;
  begin
    integer m;
    y[n+1] := 0;
    for m := n + 1 step -1 until 1 do
      y[m] := md(y[m-1] + md(r * y[m]));
    y[0] := md(r * y[0])
  end mull;

  p := 32003;

  x := 12345;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      x := md(x * x + 7 * x + 3);
      a[i,j] := x
    end;
  for i := 1 step 1 until 6 do
    b[i] := md(3 * i * i + 7 * i + 1);

  for i := 1 step 1 until 6 do
  begin
    for j := 1 step 1 until 6 do
    begin
      w[i,j] := a[i,j];
      w[i,7+j] := 0
    end;
    w[i,7] := b[i];
    w[i,7+i] := 1
  end;

  det := 1;
  for k := 1 step 1 until 6 do
  begin
    d[k] := w[k,k];
    det := md(det * d[k]);
    q := inv(d[k]);
    for j := 1 step 1 until 13 do
      w[k,j] := md(w[k,j] * q);
    for i := 1 step 1 until 6 do
    begin
      if i != k then
      begin
        q := w[i,k];
        for j := 1 step 1 until 13 do
          w[i,j] := md(w[i,j] - md(q * w[k,j]))
      end
    end
  end;

  out(det);
  for i := 1 step 1 until 6 do out(w[i,7]);
  for j := 1 step 1 until 6 do out(w[1,7+j]);

  tr := 0;
  sum := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      s := 0;
      for k := 1 step 1 until 6 do
        s := md(s + md(a[i,k] * a[k,j]));
      sum := md(sum + s);
      if i = j then tr := md(tr + s)
    end;
  out(tr);
  out(sum);

  for i := 1 step 1 until 6 do out(d[i]);

  for i := 0 step 1 until 9 do
  begin
    c[i] := md(29 * i * i * i + 17 * i + 5);
    h[i] := 0
  end;
  for i := 0 step 1 until 5 do
  begin
    u[i] := 0;
    v[i] := 0
  end;

  u[0] := 1;
  mull(u, 0, -3);
  mull(u, 1, 7);
  mull(u, 2, -12);
  mull(u, 3, 4);

  v[0] := 9;
  v[1] := 5;
  v[2] := 1;
  mull(v, 2, -3);
  mull(v, 3, -12);
  mull(v, 4, -2);

  comment remainder of P on division by the monic U;
  for i := 9 step -1 until 4 do
  begin
    q := c[i];
    for j := 0 step 1 until 4 do
      c[i-4+j] := md(c[i-4+j] - md(q * u[j]))
  end;
  for i := 0 step 1 until 3 do out(c[i]);

  comment Euclidean algorithm;
  for i := 0 step 1 until 5 do
  begin
    f[i] := v[i];
    g[i] := u[i]
  end;
  df := 5;
  dg := 4;

euclid:
  if dg >= 0 then
  begin
    t := inv(g[dg]);
  reduce:
    if df >= dg then
    begin
      q := md(f[df] * t);
      for i := 0 step 1 until dg do
        f[df-dg+i] := md(f[df-dg+i] - md(q * g[i]));
    trim:
      if df >= 0 then
      begin
        if f[df] = 0 then
        begin
          df := df - 1;
          goto trim
        end
      end;
      goto reduce
    end;
    for i := 0 step 1 until 5 do
    begin
      s := f[i];
      f[i] := g[i];
      g[i] := s
    end;
    s := df;
    df := dg;
    dg := s;
    goto euclid
  end;

  t := inv(f[df]);
  out(md(f[0] * t));
  out(md(f[1] * t));

  for i := 0 step 1 until 4 do
    for j := 0 step 1 until 5 do
      h[i+j] := md(h[i+j] + md(u[i] * v[j]));
  for i := 0 step 1 until 9 do out(h[i])
end
