begin
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real sum;
  real total;
  integer i, j;

  procedure Sum(lo, hi, expr); value lo, hi;
  begin
    integer i;
    sum := 0;
    for i := lo step 1 until hi do sum := sum + expr;
  end

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  Sum(1,10, i*i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,100, 1/i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,50, 1/(i*(i+1)));
  outreal(1, sum);
  outstring(1, "\n");

  total := 0;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      total := total + a[i,j] * b[j,i];
  Sum(1,1,total);
  outreal(1, sum);
  outstring(1, "\n");
end
