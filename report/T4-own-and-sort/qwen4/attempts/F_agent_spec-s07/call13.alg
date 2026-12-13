begin
  integer procedure modp(x, m); integer x, m; modp := x - m * (x / m);
  integer i;
  outinteger(1, modp(13849, 65536)); outstring(1, "\n");
  outinteger(1, modp(7, 3)); outstring(1, "\n");
  i := 13849 - 65536 * (13849 / 65536); outinteger(1, i); outstring(1, "\n");
  outinteger(1, 13849 / 65536); outstring(1, "\n");
  outinteger(1, modp(25173 * 1 + 13849, 65536)); outstring(1, "\n")
end
