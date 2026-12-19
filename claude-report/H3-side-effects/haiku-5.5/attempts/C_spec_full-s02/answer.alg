begin
  integer c, i, j, k, m, v;
  integer array w[1:8];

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
    loop: if d <= hi then
    begin
      total := total + e;
      d := d + 1;
      goto loop
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e);
  value lo, hi;
  integer d, lo, hi, e;
  begin
    integer best, tmp;
    d := lo;
    best := e;
    loop: d := d + 1;
    if d <= hi then
    begin
      tmp := e;
      if tmp > best then best := tmp;
      goto loop
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e);
  value init, n;
  integer d, init, n, e;
  begin
    integer cnt;
    d := init;
    cnt := 0;
    loop: if cnt < n then
    begin
      d := e;
      cnt := cnt + 1;
      goto loop
    end;
    It := d
  end;

  integer procedure Md(x, p);
  value x, p;
  integer x, p;
  begin
    integer r;
    r := x - (x % p) * p;
    if r < 0 then r := r + p;
    Md := r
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
    integer t;
    t := x;
    x := y;
    y := t
  end;

  procedure pr(n);
  value n;
  integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;

  for k := 1 step 1 until 8 do w[k] := Md(5 * k * k + 3 * k + 2, 11);
  k := 0;

  pr(S(i, 1, 6, F(i) + w[i] * i));
  pr(c);

  pr(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j)));
  pr(c);

  pr(It(v, 3, 6, Md(7 * v - F(v) + 3 * v, 10007)));
  pr(c);

  pr(Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i])));
  pr(c);

  pr(Rc(5, F(2)));
  pr(c);

  pr(Rc(4, S(i, 1, 3, F(i) + i)));
  pr(c);

  m := 10;
  pr(S(i, 1, 5, 3 * i + Inc(m, i) * 2));
  pr(m);

  i := 3;
  Swap(i, w[i]);
  pr(i);
  pr(w[1]); pr(w[2]); pr(w[3]); pr(w[4]);
  pr(w[5]); pr(w[6]); pr(w[7]); pr(w[8]);

  pr(c)
end
