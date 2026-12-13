begin
  Boolean array b[1:10], d1[1:20], d2[-10:10];
  b[1]:=d1[1]:=d2[0]:=true;
  outinteger(1, if b[1] then 1 else 0);
  outinteger(1, if d1[1] then 1 else 0);
  outinteger(1, if d2[0] then 1 else 0);
  outstring(1, "\n");
  outinteger(1, if !b[1] then 1 else 0);
  outstring(1, " neg ok\n");
  outinteger(1, if !b[1] & !d1[1] then 1 else 0);
  outstring(1, " and ok\n")
end
