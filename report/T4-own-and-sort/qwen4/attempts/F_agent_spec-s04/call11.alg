procedure apply(a) order:(n) comp:(before);
  integer array a; integer n; Boolean procedure before;
begin
  integer i;
  for i := 1 step 1 until n do
    if before(a[i], 0) then outinteger(1, a[i])
end apply;

Boolean procedure less(x, y);
  integer x, y;
  less := x < y;

begin
  integer array A[1:5];
  integer i;
  for i := 1 step 1 until 5 do A[i] := i;
  apply(A, 5, less)
end.
