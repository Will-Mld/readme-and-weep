begin
  integer i, j, k, n;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure summation(lo, hi, x, summand);
    integer lo, hi, x; real summand;
    begin
      real acc;
      acc := 0;
      for x := lo step 1 until hi do
        acc := acc + summand;
      summation := acc
    end summation;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outinteger(1, summation(1, 10, i, i*i));
  outstring(1, "\n");
  outreal(1, summation(1, 100, k, 1.0/k));
  outstring(1, "\n");
  outinteger(1, summation(1, 3, i, summation(1, 4, j, a[i,j]*b[j,i])));
  outstring(1, "\n");
  outreal(1, summation(1, 50, n, 1.0/(n*(n+1))));
  outstring(1, "\n")
end
