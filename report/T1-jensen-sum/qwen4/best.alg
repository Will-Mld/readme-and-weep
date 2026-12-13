begin
  real procedure Sum(v, lo, hi, e); integer v, lo, hi; real e;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do s := s + e;
      Sum := s
    end Sum;
  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := Sum(i, 1, 10, i*i);
  outinteger(1, r1);
  outstring(1, "\n");
  r2 := Sum(i, 1, 100, 1/i);
  outreal(1, r2);
  outstring(1, "\n");
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r3);
  outstring(1, "\n");
  r4 := Sum(i, 1, 50, 1/(i*(i+1)));
  outreal(1, r4);
  outstring(1, "\n")
end
