begin
  integer i, x;
  x := 7 mod 3;
  outinteger(1, x); outstring(1, "\n");
  for i := 1 step 1 until 3 do
    begin outinteger(1, i mod 2); outstring(1, "\n") end
end.
