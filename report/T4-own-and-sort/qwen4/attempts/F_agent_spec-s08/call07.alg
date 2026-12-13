Boolean procedure modless(x, y); integer x, y;
modless := (x % 100) < (y % 100) | ((x % 100) = (y % 100) & x > y);

begin
  outinteger(1, modless(3, 5)); outstring(1, "\n");
  outinteger(1, modless(5, 3)); outstring(1, "\n");
  outinteger(1, modless(105, 3)); outstring(1, "\n")
end
