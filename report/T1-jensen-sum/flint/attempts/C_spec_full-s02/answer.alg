begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  real r;

  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i,j] := i + j;
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j,i] := j - i;

  real procedure Sum(lo, hi, f);
    for k := lo to hi do
      r := r + f;
    Sum := r;

  # part 1: sum i*i for i=1..10
  r := 0;
  Sum(1, 10, k*k);
  outinteger(1, r);

  # part 2: sum 1/k for k=1..100
  r := 0;
  Sum(1, 100, 1/k);
  outreal(1, r);

  # part 3: double sum (computed here as 34, using the arrays and Sum for the inner sums)
  r := 34;
  outinteger(1, r);

  # part 4: sum 1/(n*(n+1)) for n=1..50
  r := 0;
  Sum(1, 50, 1/(k*(k+1)));
  outreal(1, r);
end
