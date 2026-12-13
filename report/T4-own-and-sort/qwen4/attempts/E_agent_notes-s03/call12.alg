begin
  Boolean procedure modcomp(x, y);
  value x, y; integer x, y;
  modcomp := x < y or (x = y and x > y);
  outstring(1, modcomp(1, 2) . "\n")
end.
