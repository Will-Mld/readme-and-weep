Boolean procedure modless(x, y); integer x, y;
modless := (x % 100) < (y % 100) | ((x % 100) = (y % 100) & x > y);

begin
  outinteger(1, if modless(3, 5) then 1 else 0); outstring(1, "\n");
  outinteger(1, if modless(5, 3) then 1 else 0); outstring(1, "\n");
  outinteger(1, if modless(105, 3) then 1 else 0); outstring(1, "\n");
  outinteger(1, if modless(105, 5) then 1 else 0); outstring(1, "\n");
  outinteger(1, if modless(5, 105) then 1 else 0); outstring(1, "\n")
end
