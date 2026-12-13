begin
  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer p, q, m;
  real procedure Sum(lo, hi, f);
    value lo, hi; integer lo, hi; real procedure f;
    begin
      real s; integer i;
      s := 0;
      for i := lo step 1 until hi do s := s + f(i);
      Sum := s
    end;
  real procedure t1(x); integer x; t1 := x * x;
  real procedure t2(x); integer x; t2 := 1 / x;
  real procedure t4(x); integer x; t4 := 1 / (x * (x + 1));
  real procedure jt(j); integer j; jt := a[m, j] * b[j, m];
  real procedure it(x); integer x;
    begin m := x; it := Sum(1, 4, jt) end;
  for p := 1 step 1 until 3 do
    for q := 1 step 1 until 4 do
      begin a[p, q] := p + q; b[q, p] := q - p end;
  outinteger(1, Sum(1, 10, t1)); outstring(1, "\n");
  outreal(1, Sum(1, 100, t2)); outstring(1, "\n");
  outinteger(1, Sum(1, 3, it)); outstring(1, "\n");
  outreal(1, Sum(1, 50, t4)); outstring(1, "\n")
end
