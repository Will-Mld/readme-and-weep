begin
  integer n, m;
  integer array a[1:3,1:4], b[1:4,1:3];
  real procedure Sum(idx, term, lo, hi); integer idx; real term; integer lo, hi;
    begin
      real s;
      s := 0;
      for idx := lo step 1 until hi do s := s + term;
      Sum := s
    end;
  for n := 1 step 1 until 3 do
    for m := 1 step 1 until 4 do
      begin a[n,m] := n+m; b[m,n] := m-n end;
  outreal(1, Sum(n, n*n, 1, 10));
  outstring(1, "\n");
  outreal(1, Sum(n, 1/n, 1, 100));
  outstring(1, "\n");
  outreal(1, Sum(n, Sum(m, a[n,m]*b[m,n], 1, 4), 1, 3));
  outstring(1, "\n");
  outreal(1, Sum(n, 1/(n*(n+1)), 1, 50));
  outstring(1, "\n")
end
