begin
  comment General summation: idx runs from lo to hi, summand term is
          passed by name and re-evaluated for each value of idx;

  real procedure total(idx, lo, hi, term);
    value lo, hi;
    integer idx, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for idx := lo step 1 until hi do
      s := s + term;
    total := s
  end;

  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  outreal(1, total(i, 1, 10, i * i));
  outstring(1, "\n");

  outreal(1, total(k, 1, 100, 1 / k));
  outstring(1, "\n");

  outreal(1, total(i, 1, 3, total(j, 1, 4, a[i, j] * b[j, i])));
  outstring(1, "\n");

  outreal(1, total(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
