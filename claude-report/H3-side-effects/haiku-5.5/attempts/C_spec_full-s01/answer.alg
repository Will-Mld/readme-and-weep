begin
  integer c, i, j, k, m, v, p;
  integer array w[1:8];

  integer procedure md(x, modu);
    value x, modu;
    integer x, modu;
  begin
    integer r;
    r := x - (x % modu) * modu;
    if r < 0 then r := r + modu;
    md := r
  end;

  integer procedure F(x);
    value x;
    integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end;

  integer procedure S(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
    while d <= hi do
    begin
      total := total + e;
      d := d + 1
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer best, t;
    d := lo;
    best := e;
    d := lo + 1;
    while d <= hi do
    begin
      t := e;
      if t > best then best := t;
      d := d + 1
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e);
    value init, n;
    integer d, init, n, e;
  begin
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
    It := d
  end;

  integer procedure Inc(x, s);
    value s;
    integer x, s;
  begin
    x := x + s;
    Inc := x
  end;

  integer procedure Rc(n, x);
    value n;
    integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end;

  procedure Swap(x, y);
    integer x, y;
  begin
    integer tmp;
    tmp := x;
    x := y;
    y := tmp
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for p := 1 step 1 until 8 do w[p] := md(5 * p * p + 3 * p + 2, 11);

  outinteger(1, S(i, 1, 6, F(i) + w[i] * i)); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(5, F(2))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(4, S(i, 1, 3, F(i) + i))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  m := 10;
  outinteger(1, S(i, 1, 5, 3 * i + Inc(m, i) * 2)); outstring(1, "\n");
  outinteger(1, m); outstring(1, "\n");

  i := 3;
  Swap(i, w[i]);
  outinteger(1, i); outstring(1, "\n");
  for p := 1 step 1 until 8 do
  begin
    outinteger(1, w[p]); outstring(1, "\n")
  end;

  outinteger(1, c); outstring(1, "\n")
end
