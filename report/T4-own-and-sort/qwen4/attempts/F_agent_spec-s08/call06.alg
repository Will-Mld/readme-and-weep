Boolean procedure less(x, y); integer x, y;
less := x < y;

begin
  outinteger(1, less(3, 5)); outstring(1, "\n");
  outinteger(1, less(5, 3)); outstring(1, "\n");
  outinteger(1, less(5, 5)); outstring(1, "\n")
end
