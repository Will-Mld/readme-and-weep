begin
  integer t;
  t := 25173 * 1 + 13849;
  outinteger(1, t); outstring(1, "\n");
  outinteger(1, t - (t / 65536) * 65536); outstring(1, "\n");
  outinteger(1, t / 65536); outstring(1, "\n")
end
