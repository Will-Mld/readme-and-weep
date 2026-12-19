begin
  integer i, j, k, n;
  integer r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  real procedure Sum (q, lo, hi, f);
    value lo, hi;
    integer q, lo, hi;
    real f;
    begin real acc;
      acc := 0;
      for q := lo step 1 until hi do acc := acc + f;
      Sum := acc
    end;
  for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do for i := 1 step 1 until 3 do b[j,i] := j - i;
  r1 := Sum(i, 1, 10, i*i);
  r2 := Sum(k, 1, 100, 1/k);
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  r4 := Sum(n, 1, 50, 1/(n*(n+1)));
  outinteger(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outinteger(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
end
