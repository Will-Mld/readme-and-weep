begin
  integer idx, i, j, r1, r3;
  real t2, t4;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure Sum(lo, hi, f);
    integer lo, hi; real procedure f;
    begin real s; integer ix;
      s := 0;
      for ix := lo step 1 until hi do s := s + f(ix);
      Sum := s
    end;
  real procedure sq(k); integer k; sq := k * k;
  real procedure recip(k); integer k; recip := 1 / k;
  real procedure telescopic(n); integer n; telescopic := 1 / (n * (n + 1));
  real procedure hT(j); integer j; hT := a[idx, j] * b[j, idx];
  real procedure gT(k); integer k;
    begin idx := k; gT := Sum(1, 4, hT) end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i, j] := i + j; b[j, i] := j - i end;
  r1 := Sum(1, 10, sq);
  outinteger(1, r1); outstring(1, "\n");
  t2 := Sum(1, 100, recip);
  outreal(1, t2); outstring(1, "\n");
  r3 := Sum(1, 3, gT);
  outinteger(1, r3); outstring(1, "\n");
  t4 := Sum(1, 50, telescopic);
  outreal(1, t4); outstring(1, "\n")
end
