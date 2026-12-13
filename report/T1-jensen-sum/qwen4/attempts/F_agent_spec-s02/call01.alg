begin
  integer i, j, k, n;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(lo, hi, idx, term);
    integer lo, hi, idx; real term;
    begin real s; s := 0;
      for idx := lo step 1 until hi do s := s + term;
      sum := s
    end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outinteger(1, sum(1, 10, i, i*i)); outstring(1, "\n");
  outreal(1, sum(1, 100, k, 1/k)); outstring(1, "\n");
  outinteger(1, sum(1, 3, i, sum(1, 4, j, a[i,j]*b[j,i]))); outstring(1, "\n");
  outreal(1, sum(1, 50, n, 1/(n*(n+1)))); outstring(1, "\n")
end
