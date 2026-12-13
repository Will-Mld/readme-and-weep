begin
  integer s;
  s := 39022;
  outinteger(1, s / 65536); outstring(1, "\n");
  outinteger(1, 65536 * (s / 65536)); outstring(1, "\n");
  outinteger(1, s - 65536 * (s / 65536)); outstring(1, "\n")
end.
