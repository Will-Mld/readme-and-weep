begin
  integer procedure imod(x, y);
  value x, y; integer x, y;
  imod := x - y * entier(x / y);
  outinteger(1, imod(7, 3));
  outstring(1, "\n")
end.
