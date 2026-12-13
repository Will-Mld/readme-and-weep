begin
  integer i, j, k;
  i := 13 % 4;
  outinteger(1, i); outstring(1, "\n");
  j := 7 / 2;
  outinteger(1, j); outstring(1, "\n");
  k := 13849 % 65536;
  outinteger(1, k); outstring(1, "\n");
  k := 65536 % 13849;
  outinteger(1, k); outstring(1, "\n");
  k := entier(13 % 4);
  outinteger(1, k); outstring(1, "\n")
end
