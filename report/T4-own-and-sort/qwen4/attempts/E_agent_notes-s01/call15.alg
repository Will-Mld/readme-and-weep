begin
  integer i;
  i := 1 % 65536;
  outinteger(1, i); outstring(1, "\n");
  i := 100000 % 65536;
  outinteger(1, i); outstring(1, "\n");
  i := 65535 % 100;
  outinteger(1, i); outstring(1, "\n");
  i := 13849 % 65536;
  outinteger(1, i); outstring(1, "\n");
  i := 13849 % 65535;
  outinteger(1, i); outstring(1, "\n");
  i := 13849 % 100000;
  outinteger(1, i); outstring(1, "\n")
end
