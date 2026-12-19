begin
  integer i, j, k, n;
  real s1, s2, s3, s4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  s1 := sum(i, 1, 10, i * i);
  s2 := sum(k, 1, 100, 1 / k);
  s3 := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  s4 := sum(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, entier(s1));
  outstring(1, "\n");
  outreal(1, s2);
  outstring(1, "\n");
  outinteger(1, entier(s3));
  outstring(1, "\n");
  outreal(1, s4);
  outstring(1, "\n")
end
