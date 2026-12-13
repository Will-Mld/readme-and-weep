begin
  integer i, j, h;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s;
      s := 0;
      for i := lo step 1 until hi do s := s + f;
      sum := s
    end sum;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i, j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j, i] := j - i;
  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 100, 1.0 / i));
  outstring(1, "\n");
  outreal(1, sum(j, 1, 4, sum(h, 1, 3, a[i, j] * b[j, i])));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 50, 1.0 / (i * (i + 1))));
  outstring(1, "\n")
end
