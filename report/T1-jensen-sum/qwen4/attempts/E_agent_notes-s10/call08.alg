begin
  integer p, q;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s;
      s := 0;
      for i := lo step 1 until hi do s := s + f;
      sum := s
    end sum;
  for p := 1 step 1 until 3 do
    for q := 1 step 1 until 4 do a[p, q] := p + q;
  for p := 1 step 1 until 4 do
    for q := 1 step 1 until 3 do b[p, q] := p - q;
  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 100, 1.0 / i));
  outstring(1, "\n");
  outreal(1, sum(p, 1, 4, sum(q, 1, 3, a[q, p] * b[p, q])));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 50, 1.0 / (i * (i + 1))));
  outstring(1, "\n")
end
