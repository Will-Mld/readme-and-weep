begin
  # Declarations
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  real r;
  integer current_i;

  # Fill arrays
  for i := 1 until 3 do
    for j := 1 until 4 do
      a[i,j] := i + j;
  for j := 1 until 4 do
    for i := 1 until 3 do
      b[j,i] := j - i;

  # Generic summation procedure Sum(lo, hi, f)
  real procedure Sum(lo, hi, f);
    integer lo, hi, k;
    real s;
    procedure f;
    s := 0;
    for k := lo until hi do
      s := s + f(k);
    Sum := s;
  # Function Sq(k) = k*k
  real procedure Sq(k);
  Sq := k * k;
  # Function Rk(k) = 1/k
  real procedure Rk(k);
  Rk := 1 / k;
  # Function Rn(n) = 1/(n*(n+1))
  real procedure Rn(n);
  Rn := 1 / (n * (n + 1));
  # Function Prod(j) = a[current_i, j] * b[j, current_i]
  integer procedure Prod(j);
  Prod := a[current_i, j] * b[j, current_i];
  # Function Inner(i) = Sum(1,4,Prod) with current_i set
  real procedure Inner(i);
  current_i := i;
  Inner := Sum(1, 4, Prod);

  # Compute results
  r := Sum(1, 10, Sq);
  outreal(1, r);
  r := Sum(1, 100, Rk);
  outreal(1, r);
  r := Sum(1, 3, Inner);
  outreal(1, r);
  r := Sum(1, 50, Rn);
  outreal(1, r);
end
