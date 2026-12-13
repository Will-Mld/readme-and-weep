begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(aa, bb, v, f)(integer aa, bb, v);
    real procedure f;
    begin real s; s := 0; for v := aa step 1 until bb do s := s + f(v); sum := s end;
  real procedure sq(x); integer x; sq := x * x;
  real procedure inv(x); integer x; inv := 1.0 / x;
  real procedure t(x); integer x; t := 1.0 / (x * (x + 1));
  real procedure innerf(m); integer m; innerf := a[i, m] * b[m, i];
  real procedure outerf(x); integer x; outerf := sum(j, 1, 4, innerf);
  begin
    for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
        begin a[i, j] := i + j; b[j, i] := j - i end;
    outreal(1, sum(1, 10, i, sq)); outstring(1, "\n");
    outreal(1, sum(1, 100, j, inv)); outstring(1, "\n");
    outreal(1, sum(1, 3, i, outerf)); outstring(1, "\n");
    outreal(1, sum(1, 50, i, t)); outstring(1, "\n")
  end
end.
