begin
integer t, q;
t := 25173*1+13849;
q := t % 65536;
outinteger(1, t);
outstring(1, "\n");
outinteger(1, q);
outstring(1, "\n");
outinteger(1, t - q*65536);
outstring(1, "\n");
t := 25173*39022+13849;
q := t % 65536;
outinteger(1, t);
outstring(1, "\n");
outinteger(1, q);
outstring(1, "\n");
outinteger(1, t - q*65536);
outstring(1, "\n");
end
