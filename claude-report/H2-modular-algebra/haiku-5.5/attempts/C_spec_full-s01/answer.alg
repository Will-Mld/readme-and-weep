end;

  procedure nl; outstring(1, "\n");

  procedure mullin(c); value c; integer c;
  begin
    integer kk2, cc;
    cc := md(c);
    pl[dg+1] := 0;
    for kk2 := dg+1 step -1 until 1 do
      pl[kk2] := md(pl[kk2-1] + cc * pl[kk2]);
    pl[0] := md(cc * pl[0]);
    dg := dg + 1
  end;

  procedure solve;
  begin
    integer i2, k2, s2;
    for i2 := 1 step 1 until 6 do
    begin
      s2 := rhs[i2];
      for k2 := 1 step 1 until i2-1 do
        s2 := md(s2 - l[i2,k2] * y[k2]);
      y[i2] := s2
    end;
    for i2 := 6 step -1 until 1 do
    begin
      s2 := y[i2];
      for k2 := i2+1 step 1 until 6 do
        s2 := md(s2 - u[i2,k2] * xs[k2]);
      xs[i2] := md(s2 * invu[i2])
    end
  end;

  procedure polyrem;
  begin
    integer kp, qq2, il;
    il := inv(fb[dfb]);
    L1: if dfa < 0 then goto done1;
    if fa[dfa] = 0 then begin dfa := dfa - 1; goto L1 end;
    if dfa < dfb then goto done1;
    qq2 := md(fa[dfa] * il);
    for kp := 0 step 1 until dfb do
      fa[dfa-dfb+kp] := md(fa[dfa-dfb+kp] - qq2 * fb[kp]);
    dfa := dfa - 1;
    goto L1;
    done1:
  end;

  x[0] := 12345;
  for t := 1 step 1 until 36 do
    x[t] := md(x[t-1] * x[t-1] + 7 * x[t-1] + 3);
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
      a[i,j] := x[6*(i-1)+j];
  for i := 1 step 1 until 6 do
    b[i] := md(3*i*i + 7*i + 1);

  for k := 1 step 1 until 6 do
  begin
    for j := k step 1 until 6 do
    begin
      s := a[k,j];
      for m := 1 step 1 until k-1 do
        s := md(s - l[k,m] * u[m,j]);
      u[k,j] := s
    end;
    invd := inv(u[k,k]);
    invu[k] := invd;
    l[k,k] := 1;
    for i := k+1 step 1 until 6 do
    begin
      s := a[i,k];
      for m := 1 step 1 until k-1 do
        s := md(s - l[i,m] * u[m,k]);
      l[i,k] := md(s * invd)
    end
  end;

  s := 1;
  for k := 1 step 1 until 6 do
    s := md(s * u[k,k]);
  outinteger(1, s); nl;

  for i := 1 step 1 until 6 do rhs[i] := b[i];
  solve;
  for i := 1 step 1 until 6 do outinteger(1, xs[i]);
  nl;

  for j := 1 step 1 until 6 do
  begin
    for i := 1 step 1 until 6 do
      if i = j then rhs[i] := 1 else rhs[i] := 0;
    solve;
    ainv1[j] := xs[1]
  end;
  for j := 1 step 1 until 6 do outinteger(1, ainv1[j]);
  nl;

  tr := 0; tot := 0;
  for i := 1 step 1 until 6 do
    for j := 1 step 1 until 6 do
    begin
      s := 0;
      for k := 1 step 1 until 6 do
        s := md(s + a[i,k] * a[k,j]);
      tot := tot + s;
      if i = j then tr := tr + s
    end;
  outinteger(1, md(tr)); outinteger(1, md(tot)); nl;

  for k := 1 step 1 until 6 do outinteger(1, u[k,k]);
  nl;

  for t := 0 step 1 until 9 do
    pc[t] := md(29*t*t*t + 17*t + 5);

  for k := 0 step 1 until 12 do pl[k] := 0;
  pl[0] := 1; dg := 0;
  mullin(-3); mullin(7); mullin(-12); mullin(4);
  for k := 0 step 1 until 4 do uc[k] := pl[k];

  for d := 9 step -1 until 4 do
  begin
    q := pc[d];
    for k := 0 step 1 until 4 do
      pc[d-4+k] := md(pc[d-4+k] - q * uc[k])
  end;
  for k := 0 step 1 until 3 do outinteger(1, pc[k]);
  nl;

  for k := 0 step 1 until 12 do pl[k] := 0;
  pl[0] := 1; dg := 0;
  mullin(-3); mullin(-12); mullin(-2);
  for k := 0 step 1 until 12 do vv[k] := 0;
  for k := 0 step 1 until 3 do
  begin
    vv[k+2] := md(vv[k+2] + pl[k]);
    vv[k+1] := md(vv[k+1] + 5 * pl[k]);
    vv[k] := md(vv[k] + 9 * pl[k])
  end;

  for k := 0 step 1 until 12 do
  begin
    fa[k] := vv[k];
    fb[k] := 0
  end;
  for k := 0 step 1 until 4 do fb[k] := uc[k];
  dfa := 5; dfb := 4;
  L2: if dfb < 0 then goto gd;
  polyrem;
  for k := 0 step 1 until 12 do
  begin
    tmp[k] := fa[k]; fa[k] := fb[k]; fb[k] := tmp[k]
  end;
  d := dfa; dfa := dfb; dfb := d;
  goto L2;
  gd: il2 := inv(fa[dfa]);
  g0 := md(fa[0] * il2);
  g1 := md(fa[1] * il2);
  outinteger(1, g0); outinteger(1, g1); nl;

  for k := 0 step 1 until 9 do
  begin
    s := 0;
    for i := 0 step 1 until 4 do
      if (k-i >= 0) & (k-i <= 5) then
        s := md(s + uc[i] * vv[k-i]);
    outinteger(1, s)
  end;
  nl
end
