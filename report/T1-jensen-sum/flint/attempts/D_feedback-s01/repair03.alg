begin
  real sum;
  real r[1:3];
  integer i, j, k, n;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];

  procedure Sum(lo, hi, v, f);
  value lo, hi;
  integer lo, hi;
  integer v;
  real f;
  begin
    sum := 0;
    for v := lo step 1 until hi do sum := sum + f;
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  Sum(1,10,i,i*i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,100,k,1/k);
  outreal(1, sum);
  outstring(1, "\n");

  for i := 1 step 1 until 3 do
    Sum(1,4,j,a[i,j] * b[j,i]);
    r[i] := sum;
  Sum(1,3,i,r[i]);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,50,n,1/(n*(n+1)));
  outreal(1, sum);
  outstring(1, "\n");
end
