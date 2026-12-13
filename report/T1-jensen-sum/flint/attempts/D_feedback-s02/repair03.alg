begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  real r;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  real procedure Sum(lo, hi, f); integer lo; integer hi; procedure f;
    integer k;
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + f(k);
    Sum := s;

  real procedure Sq(k); integer k;
    Sq := k * k;

  real procedure Rk(k); integer k;
    Rk := 1 / k;

  real procedure Rn(k); integer k;
    Rn := 1 / (k * (k + 1));

  real procedure Inner(i); integer i;
    real r;
    real procedure F(j); integer j;
      F := a[i,j] * b[j,i];
    r := Sum(1,4,F);
    Inner := r;

  r := Sum(1,10, Sq);
  outreal(1, r);
  r := Sum(1,100, Rk);
  outreal(1, r);
  r := Sum(1,3, Inner);
  outreal(1, r);
  r := Sum(1,50, Rn);
  outreal(1, r);
end
