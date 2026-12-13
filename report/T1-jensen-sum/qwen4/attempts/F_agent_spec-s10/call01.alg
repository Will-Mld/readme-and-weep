begin
  integer i, j, k, n;
  integer array a[1:3,1:4], b[1:4,1:3];
  real procedure Sum(v, lo, hi, summand);
    integer v, lo, hi; real summand;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do s := s + summand;
      Sum := s
    end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outinteger(1, Sum(i, 1, 10, i*i));
  outstring(1, "\n");
  outreal(1, Sum(k, 1, 100, 1/k));
  outstring(1, "\n");
  outreal(1, Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i])));
  outstring(1, "\n");
  outreal(1, Sum(n, 1, 50, 1/(n*(n+1))));
  outstring(1, "\n")
end
