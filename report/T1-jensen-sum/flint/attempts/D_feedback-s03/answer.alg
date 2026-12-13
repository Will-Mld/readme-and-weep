begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j;
  real r1, r2, r3, r4;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i+j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j-i;

  real procedure Sum (L, U, term);
    integer L, U;
    real term;
    real total;
    total := 0;
    for k := L step 1 until U do total := total + term;
    Sum := total;

  r1 := Sum(1,10, k*k*1.0);
  r2 := Sum(1,100, 1/k);
  r3 := Sum(1,3, Sum(1,4, a[k,j]*b[j,k]*1.0));
  r4 := Sum(1,50, 1/(k*(k+1)));

  outreal(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outreal(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n");
end
