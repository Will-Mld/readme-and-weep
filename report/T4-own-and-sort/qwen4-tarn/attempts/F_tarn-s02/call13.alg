begin
integer procedure f(x); integer x;
  begin integer y; y:=x*2; f:=y; end
integer junk;
integer junk2;
junk:=f(3);
junk2:=f(4);
outinteger(1,junk);
outinteger(1,junk2);
end
