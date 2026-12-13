begin
  real procedure SUM(term, lo, hi);
    value lo, hi; integer lo, hi; real procedure term;
    begin real s; integer i;
      s := 0;
      for i := lo step 1 until hi do s := s + term(i);
      SUM := s
    end;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer ii;
  real procedure T1(i); T1 := i * i;
  real procedure T2(k); T2 := 1.0 / k;
  real procedure T3j(j); T3j := a[ii, j] * b[j, ii];
  real procedure T3i(i); begin ii := i; T3i := SUM(T3j, 1, 4) end;
  real procedure T4(n); T4 := 1.0 / (n * (n + 1));
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outreal(1, SUM(T1, 1, 10)); outstring(1, "\n");
  outreal(1, SUM(T2, 1, 100)); outstring(1, "\n");
  outreal(1, SUM(T3i, 1, 3)); outstring(1, "\n");
  outreal(1, SUM(T4, 1, 50)); outstring(1, "\n")
end
