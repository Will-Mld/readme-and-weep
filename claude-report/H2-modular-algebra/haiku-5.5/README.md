# H2 Modular algebra × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**None correct** (C 0/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by the translator 3 | 127 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s01](attempts/C_spec_full-s01.md): rejected by the translator (no correct program; this is the closest miss). File: [best.alg](best.alg)

*What it is:* 173 lines, 4 procedures.

*Automatic checks:* 103 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:172: error: identifier 'md' not declared (see line 8)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:150: error: missing bracket 'begin'`).

```algol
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
```

## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by the translator | tr | 173 lines, 4 procedures | 103 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:172: error: identifier 'md' not declared (see line 8)`) | output-limit: reply cut by 32768 output-token cap (thinking used ~32k); harness took only last fence = continuation fragment; joined fragments pass 37/37 |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by the translator | tr | 199 lines, 5 procedures | 73 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:96: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:198: error: identifier 'db' not declared (see line 173)`) | syntax: (* ... *) comments are not ALGOL 60 (use comment) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by the translator | tr | 234 lines, 9 procedures | 102 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:120: error: invalid start of program or precompiled procedure`); number syntax (exponent written `e`, or `.5` style constants) (`prog.alg:133: error: real constant '1.' incomplete`) | syntax: prog.alg:106 'invalid use of delimiter ( / invalid character _' (non-ALGOL text/comment form in code) |
