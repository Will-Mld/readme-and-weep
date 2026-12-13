begin
  integer s, i, q;
  s := 150000;
  q := s / 65536;
  outinteger(1, q); outstring(1, " ");
  outinteger(1, s - 65536 * q); outstring(1, "\n");
  s := 25173 * s + 13849;
  outinteger(1, s); outstring(1, "\n")
end.
