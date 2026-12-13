begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  real r;

  # Fill arrays
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  # Generic summation procedure (returns real)
  real procedure Sum(lo, hi, f);
    integer lo, hi, k;
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + f(k);
    Sum := s;
  # Specifications: value lo, hi; integer lo, hi; procedure f;

  # Function Sq(k) = k*k
  integer procedure Sq(k);
    Sq := k * k;
  # Function Rk(k) = 1/k
  real procedure Rk(k);
    Rk := 1 / k;
  # Function Rn(k) = 1/(k*(k+1))
  real procedure Rn(k);
    Rn := 1 / (k * (k + 1));

  # For the double sum, define Inner(i) = Sum(1,4, F) where F(j) = a[i,j]*b[j,i]
  # We'll define Inner as an integer function that calls Sum.
  # Since MARST requires all formal parameters specified, we'll declare Inner with i as integer.
  integer procedure Inner(i);
    integer i;
    # Define F as a function (procedure) that uses i. F(j) = a[i,j]*b[j,i].
    # We'll declare F as an integer function with parameter j.
    integer procedure F(j);
      F := a[i,j] * b[j,i];
    # Now call Sum for the inner sum (lo=1, hi=4, f=F)
    r := Sum(1, 4, F);
    Inner := r;
  # Note: The above Inner is a function of i, and we call Sum(1,3, Inner) for the double sum.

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
