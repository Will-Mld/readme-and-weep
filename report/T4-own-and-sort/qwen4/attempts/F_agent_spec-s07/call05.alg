begin
  integer procedure f(x); integer x;
  begin own integer c; c := c + x; f := c end f;
  integer i;
  for i := 1 step 1 until 5 do outinteger(1, f(1))
end
