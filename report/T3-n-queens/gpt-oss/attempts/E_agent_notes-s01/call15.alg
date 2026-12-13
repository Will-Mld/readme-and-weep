begin
   array a : (1:10) of integer;
   integer i;
   for i := 1 step 1 until 10 do
      a[i] := i;
   for i := 1 step 1 until 10 do
      outinteger(1, a[i]);
end.
