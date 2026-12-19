begin
  integer p;

  integer procedure md(x); value x; integer x;
  begin
    integer r;
    r := x - (x % p) * p;
    if r < 0 then r := r + p;
    md := r
  end md;

  integer procedure inv(a); value a; integer a;
  begin
    integer r, base, e;
    r := 1;
    base := a;
    e := p - 2;
  loop:
    if e > 0 then
    begin
      if e - (e % 2) * 2 = 1 then r := md(r * base);
      base := md(base * base);
      e := e % 2;
      go to loop
    end;
    inv := r
  end inv;

  procedure out(v); value v; integer v;
  begin
    outinteger(1, v);
    outstring(1, "\n")
  end out;

  p := 32003;

  begin
    integer array A[1:6, 1:6], M[1:6, 1:13];
    integer i, j, k, x, f, piv, det, s, tr, tot;

    x := 12345;
    for i := 1 step 1 until 6 do
      for j := 1 step 1 until 6 do
      begin
        x := md(x * x + 7 * x + 3);
        A[i, j] := x
      end;

    for i := 1 step 1 until 6 do
    begin
      for j := 1 step 1 until 6 do
      begin
        M[i, j] := A[i, j];
        M[i, j + 7] := if i = j then 1 else 0
      end;
      M[i, 7] := md(3 * i * i + 7 * i + 1)
    end;

    for k := 1 step 1 until 6 do
    begin
      piv := inv(M[k, k]);
      for i := 1 step 1 until 6 do
        if i != k then
        begin
          f := md(M[i, k] * piv);
          for j := 1 step 1 until 13 do
            M[i, j] := md(M[i, j] - md(f * M[k, j]))
        end
    end;

    comment 1: determinant;
    det := 1;
    for i := 1 step 1 until 6 do det := md(det * M[i, i]);
    out(det);

    comment 2: solution;
    for i := 1 step 1 until 6 do
      out(md(M[i, 7] * inv(M[i, i])));

    comment 3: first row of the inverse;
    piv := inv(M[1, 1]);
    for j := 8 step 1 until 13 do
      out(md(M[1, j] * piv));

    comment 4: trace and entry sum of A*A;
    tr := 0;
    tot := 0;
    for i := 1 step 1 until 6 do
      for j := 1 step 1 until 6 do
      begin
        s := 0;
        for k := 1 step 1 until 6 do
          s := md(s + md(A[i, k] * A[k, j]));
        if i = j then tr := md(tr + s);
        tot := md(tot + s)
      end;
    out(tr);
    out(tot);

    comment 5: diagonal of U;
    for i := 1 step 1 until 6 do out(M[i, i])
  end;

  begin
    integer array c, U, V, W, r, ff, gg[0:9];
    integer i, k, q, du, dv, df, dg, t, lead;

    procedure linear(a, d, root); integer array a; integer d, root;
    begin
      comment multiply a of degree d by (x - root);
      integer j, z;
      z := root;
      a[d + 1] := a[d];
      for j := d step -1 until 1 do
        a[j] := md(a[j - 1] - md(z * a[j]));
      a[0] := md(-md(z * a[0]));
      d := d + 1
    end linear;

    integer procedure degree(a, start); value start;
      integer array a; integer start;
    begin
      integer d;
      d := start;
    again:
      if d >= 0 then
      begin
        if a[d] = 0 then
        begin
          d := d - 1;
          go to again
        end
      end;
      degree := d
    end degree;

    for i := 0 step 1 until 9 do
    begin
      c[i] := md(29 * i * i * i + 17 * i + 5);
      U[i] := 0;
      V[i] := 0;
      W[i] := 0
    end;

    U[0] := 1;
    du := 0;
    linear(U, du, 3);
    linear(U, du, -7);
    linear(U, du, 12);
    linear(U, du, -4);

    comment V starts as x^2 + 5x + 9;
    V[0] := 9;
    V[1] := 5;
    V[2] := 1;
    dv := 2;
    linear(V, dv, 3);
    linear(V, dv, 12);
    linear(V, dv, 2);

    comment 6: remainder of P on division by U;
    for i := 0 step 1 until 9 do r[i] := c[i];
    for k := 9 step -1 until 4 do
    begin
      q := r[k];
      for i := 0 step 1 until 4 do
        r[k - 4 + i] := md(r[k - 4 + i] - md(q * U[i]))
    end;
    for i := 0 step 1 until 3 do out(r[i]);

    comment 7: gcd by the Euclidean algorithm;
    for i := 0 step 1 until 9 do
    begin
      ff[i] := U[i];
      gg[i] := V[i]
    end;
    df := du;
    dg := dv;
  euclid:
    if dg >= 0 then
    begin
      lead := inv(gg[dg]);
    reduce:
      if df >= dg then
      begin
        q := md(ff[df] * lead);
        for i := 0 step 1 until dg do
          ff[df - dg + i] := md(ff[df - dg + i] - md(q * gg[i]));
        df := degree(ff, df);
        go to reduce
      end;
      for i := 0 step 1 until 9 do
      begin
        t := ff[i];
        ff[i] := gg[i];
        gg[i] := t
      end;
      t := df;
      df := dg;
      dg := t;
      go to euclid
    end;
    lead := inv(ff[df]);
    out(md(ff[0] * lead));
    out(md(ff[1] * lead));

    comment 8: product U*V;
    for i := 0 step 1 until du do
      for k := 0 step 1 until dv do
        W[i + k] := md(W[i + k] + md(U[i] * V[k]));
    for i := 0 step 1 until 9 do out(W[i])
  end
end
