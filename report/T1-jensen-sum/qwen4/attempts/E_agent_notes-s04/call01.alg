begin
  integer i, j, n;
  array a[1:3, 1:4], b[1:4, 1:3];

  real procedure summation(lo, hi, idx, f);
  value lo, hi;
  integer lo, hi, idx, n2; real f;
  begin
    real t;
    t := 0;
    for idx := lo step 1 until hi do
      t := t + f;
    summation := t
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i, j] := i + j; b[j, i] := j - i end;

  outreal(1, summation(1, 10, n, n*n));
  outstring(1, "\n");
  outreal(1, summation(1, 100, n, 1.0/n));
  outstring(1, "\n");
  outreal(1, summation(1, 3, i, summation(1, 4, j, a[i,j]*b[j,i])));
  outstring(1, "\n");
  outreal(1, summation(1, 50, n, 1.0/(n*(n+1))));
  outstring(1, "\n");
end
