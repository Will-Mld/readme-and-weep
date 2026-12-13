begin
  Boolean array b[1:10], d[1:20], e[-10:10];
  integer i;
  b[1]:=d[1]:=e[0]:=true;
  outinteger(1, if b[1] then 1 else 0);
  outinteger(1, if d[1] then 1 else 0);
  outinteger(1, if e[0] then 1 else 0);
  outstring(1, "\n");
  b[1]:=d[1]:=e[0]:=false;
  outinteger(1, if b[1] then 1 else 0);
  outstring(1, "\n")
end
