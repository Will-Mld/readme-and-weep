begin
  integer a, b, c;
  a:=39022; b:=65536; c:=65535;
  outinteger(1, a % b); outstring(1, "\n");
  outinteger(1, a % c); outstring(1, "\n");
  outinteger(1, a % 65536); outstring(1, "\n");
  outinteger(1, 100000 % 65536); outstring(1, "\n");
  outinteger(1, 25173*1+13849 % 65536); outstring(1, "\n")
end
