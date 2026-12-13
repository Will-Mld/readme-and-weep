begin
  integer i, j, n, r1, r3;
  array a[1:3, 1:4];
  array b[1:4, 1:3];

  real procedure sum(f, ix, lo, hi);
    real f; integer ix, lo, hi;
    begin
      real s;
      s := 0;
      for ix := lo step 1 until hi do s := s + f;
      sum := s
    end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;

  r1 := sum(i*i, i, 1, 10);
  outinteger(1, r1);
  outstring(1, "\n");

  outreal(1, sum(1.0/i, i, 1, 100));
  outstring(1, "\n");

  r3 := sum(sum(a[i,j]*b[j,i], j, 1, 4), i, 1, 3);
  outinteger(1, r3);
  outstring(1, "\n");

  outreal(1, sum(1.0/(n*(n+1)), n, 1, 50));
  outstring(1, "\n");
end
