begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sigma(k, lower, upper, term);
    value lower, upper;
    integer k, lower, upper;
    real term;
    comment k and term are called by name, so term is evaluated
      anew for every value assigned to the index k;
  begin
    real s;
    s := 0;
    for k := lower step 1 until upper do
      s := s + term;
    sigma := s
  end sigma;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sigma(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sigma(k, 1, 100, 1 / k));
  outstring(1, "\n");

  r := sigma(i, 1, 3, sigma(j, 1, 4, a[i,j] * b[j,i]));
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sigma(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
