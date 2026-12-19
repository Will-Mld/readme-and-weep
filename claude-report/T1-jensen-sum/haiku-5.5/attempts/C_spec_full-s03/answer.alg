begin
  real procedure summ(k, lo, hi, f);
    value lo, hi;
    integer k, lo, hi;
    real f;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + f;
    summ := s
  end;

  integer i, j, k, n, s1;
  real s2, s3, s4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  s1 := summ(i, 1, 10, i * i);
  s2 := summ(k, 1, 100, 1 / k);
  s3 := summ(i, 1, 3, summ(j, 1, 4, a[i, j] * b[j, i]));
  s4 := summ(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, s1); outstring(1, "\n");
  outreal(1, s2); outstring(1, "\n");
  outreal(1, s3); outstring(1, "\n");
  outreal(1, s4); outstring(1, "\n")
end
