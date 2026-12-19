begin
  comment general summation: i and term are called by name,
    so term is re-evaluated for each value of the index i;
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
  end sum;

  integer i, j, k, n;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  outreal(1, sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i])));
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
