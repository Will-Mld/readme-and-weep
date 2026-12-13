begin
  integer a, b, c;
  Boolean p;
  a := 0; b := 0;
  p := a = 0 & b = 0;
  if p then outstring(1, "and ok\n");
  p := a = 1 & b = 0;
  if p then outstring(1, "BAD2\n");
  c := 0;
  p := 1 = 0;
  if p then c := 1;
  outinteger(1, c); outstring(1, "\n");
  c := 0;
  p := (0 = 1) & (1 = 0);
  outstring(1, "test2\n")
end.
