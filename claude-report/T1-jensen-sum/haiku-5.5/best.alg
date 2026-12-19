begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure summ(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    summ := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  outinteger(1, entier(summ(i, 1, 10, 1.0*i*i) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(k, 1, 100, 1.0/k));
  outstring(1, "\n");

  outinteger(1, entier(summ(i, 1, 3, summ(j, 1, 4, 1.0*a[i, j]*b[j, i])) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(n, 1, 50, 1.0/(n*(n+1))));
  outstring(1, "\n")
end
