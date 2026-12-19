begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real r;

  real procedure sum(idx, lo, hi, term);
    value lo, hi;
    integer idx, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for idx := lo step 1 until hi do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  r := sum(i, 1, 10, i * i);
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(k, 1, 100, 1 / k);
  outreal(1, r);
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(n, 1, 50, 1 / (n * (n + 1)));
  outreal(1, r);
  outstring(1, "\n")
end
