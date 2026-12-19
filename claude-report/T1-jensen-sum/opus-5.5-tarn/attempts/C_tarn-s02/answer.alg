begin
  integer i, j, k, n, r;
  real x;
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

  r := sum(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  x := sum(k, 1, 100, 1 / k);
  outreal(1, x);
  outstring(1, "\n");

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, r);
  outstring(1, "\n");

  x := sum(n, 1, 50, 1 / (n * (n + 1)));
  outreal(1, x);
  outstring(1, "\n")
end
