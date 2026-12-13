begin
  array a[1:20];
  integer i;
  for i := 1 step 1 until 5 do
    a[i] := i*2;
  for i := 1 step 1 until 5 do
    outinteger(1, a[i])
end
