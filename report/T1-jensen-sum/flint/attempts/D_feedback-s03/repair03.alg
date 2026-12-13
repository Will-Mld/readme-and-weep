begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  integer gi;
  real r1, r2, r3, r4;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  real procedure Sum(L, U, F);
  value L, U;
  integer L, U;
  procedure F;
  begin
    integer k;
    real total;
    total := 0;
    for k := L step 1 until U do total := total + F(k);
    Sum := total;
  end;

  real procedure S1(i);
  value i;
  integer i;
  S1 := i * i;

  real procedure S2(k);
  value k;
  integer k;
  S2 := 1 / k;

  real procedure S4(n);
  value n;
  integer n;
  S4 := 1 / (n * (n + 1));

  real procedure J(j);
  value j;
  integer j;
  J := a[gi,j] * b[j,gi];

  real procedure Inner(i);
  value i;
  integer i;
  gi := i;
  Inner := Sum(1, 4, J);

  r1 := Sum(1, 10, S1);
  r2 := Sum(1, 100, S2);
  r3 := Sum(1, 3, Inner);
  r4 := Sum(1, 50, S4);

  outreal(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outreal(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n");
end
