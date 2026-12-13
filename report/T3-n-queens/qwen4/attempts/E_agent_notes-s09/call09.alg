begin
  integer a, b;
  a := 0; b := 0;
  if a = 0 & b = 0 then outstring(1, "and ok\n") else outstring(1, "and BAD\n");
  if a = 1 & b = 0 then outstring(1, "BAD2\n") else outstring(1, "or-not ok\n");
  outinteger(1, 0 = 1 & 1 = 0);
  outstring(1, "\n")
end.
