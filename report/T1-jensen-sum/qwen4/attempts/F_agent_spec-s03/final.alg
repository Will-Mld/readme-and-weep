begin
  real procedure sumto(idx, lo, hi, summand);
    value lo, hi;
    integer idx; integer lo, hi; real summand;
  begin
    real s; s := 0;
    for idx := lo step 1 until hi do s := s + summand;
    sumto := s
  end;
  integer i, j, k, n;
  array a[1:3, 1:4], b[1:4, 1:3];
  real r1, r2, r3, r4;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := sumto(k, 1, 10, k*k);
  outreal(1, r1); outstring(1, "\n");
  r2 := sumto(k, 1, 100, 1/k);
  outreal(1, r2); outstring(1, "\n");
  r3 := sumto(i, 1, 3, sumto(j, 1, 4, a[i,j]*b[j,i]));
  outreal(1, r3); outstring(1, "\n");
  r4 := sumto(n, 1, 50, 1/(n*(n+1)));
  outreal(1, r4); outstring(1, "\n")
end
