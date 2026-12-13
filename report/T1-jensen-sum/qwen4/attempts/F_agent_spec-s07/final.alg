begin
  integer i, j;
  real procedure SUM(term, lo, hi);
    value lo, hi; integer lo, hi; real procedure term;
    begin real s; integer k;
      s := 0;
      for k := lo step 1 until hi do s := s + term(k);
      SUM := s
    end;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer ii;
  real procedure T1(x); integer x; T1 := x * x;
  real procedure T2(x); integer x; T2 := 1.0 / x;
  real procedure T3j(x); integer x; T3j := a[ii, x] * b[x, ii];
  real procedure T3i(x); integer x; begin ii := x; T3i := SUM(T3j, 1, 4) end;
  real procedure T4(x); integer x; T4 := 1.0 / (x * (x + 1));
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outreal(1, SUM(T1, 1, 10)); outstring(1, "\n");
  outreal(1, SUM(T2, 1, 100)); outstring(1, "\n");
  outreal(1, SUM(T3i, 1, 3)); outstring(1, "\n");
  outreal(1, SUM(T4, 1, 50)); outstring(1, "\n")
end
