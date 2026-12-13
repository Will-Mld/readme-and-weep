begin
  real sum;
  integer i, j, p, q;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real array r[1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  procedure Sum(lo, hi, idx, f); value lo, hi; integer lo; integer hi; integer idx; real f; begin sum := 0; for idx := lo step 1 until hi do sum := sum + f; end endprocedure

  Sum(1,10, i, i*i*1.0);
  outreal(1, sum); outstring(1, "\n");

  Sum(1,100, i, 1/i);
  outreal(1, sum); outstring(1, "\n");

  Sum(1,50, i, 1/(i*(i+1)));
  outreal(1, sum); outstring(1, "\n");

  for p := 1 step 1 until 3 do
    Sum(1,4, q, (a[p,q] * b[q,p]) * 1.0);
    r[p] := sum;
  Sum(1,3, p, r[p]);
  outreal(1, sum); outstring(1, "\n");

end
