begin
  real procedure Sum(m, n, term); integer m, n; real procedure term;
    begin real s; integer k;
      s := 0;
      for k := m step 1 until n do s := s + term(k);
      Sum := s
    end;
  real procedure sq(x); integer x; sq := x * x;
  real procedure rec(x); integer x; rec := 1/x;
  real procedure rec2(x); integer x; rec2 := 1/(x*(x+1));
  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer ii;
  real procedure jT(x); integer x; jT := a[ii, x] * b[x, ii];
  real procedure iT(x); integer x;
    begin ii := x; iT := Sum(1, 4, jT) end;
  real S1, S2, S3, S4;
  integer i, j;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i, j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j, i] := j - i;
  S1 := Sum(1, 10, sq);
  S2 := Sum(1, 100, rec);
  S3 := Sum(1, 3, iT);
  S4 := Sum(1, 50, rec2);
  outinteger(1, S1); outstring(1, "\n");
  outreal(1, S2); outstring(1, "\n");
  outinteger(1, S3); outstring(1, "\n");
  outreal(1, S4); outstring(1, "\n")
end
