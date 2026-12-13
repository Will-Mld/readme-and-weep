begin
  real procedure summ(lo, hi, idx, f);
    value lo, hi;
    integer lo, hi, idx; real f;
    begin
      real s; s := 0.0;
      for idx := lo step 1 until hi do s := s + f;
      summ := s
    end;
  integer array a[1:3,1:4], b[1:4,1:3];
  integer i, j, k, n;
  real r1, r2, r3, r4;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := summ(1, 10, k, k*k);
  outreal(1, r1); outstring(1, "\n");
  r2 := summ(1, 100, k, 1.0/k);
  outreal(1, r2); outstring(1, "\n");
  r3 := summ(1, 3, i, summ(1, 4, j, a[i,j]*b[j,i]));
  outreal(1, r3); outstring(1, "\n");
  r4 := summ(1, 50, n, 1.0/(n*(n+1)));
  outreal(1, r4); outstring(1, "\n")
end
