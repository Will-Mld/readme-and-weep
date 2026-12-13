begin
  real total;
  integer i, j, k, n;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  integer r[1:3];

  procedure Sum(lo, hi, idx, f); value lo, hi; integer lo, hi; integer idx; real f; begin total := 0; for idx := lo step 1 until hi do total := total + f; end

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  Sum(1,10, i, i*i);
  outreal(1, total); outstring(1, "\n");

  Sum(1,100, k, 1/k);
  outreal(1, total); outstring(1, "\n");

  Sum(1,50, n, 1/(n*(n+1)));
  outreal(1, total); outstring(1, "\n");

  for i := 1 step 1 until 3 do
    Sum(1,4, j, a[i,j] * b[j,i]);
    r[i] := total;
  Sum(1,3, i, r[i]);
  outreal(1, total); outstring(1, "\n");
end
