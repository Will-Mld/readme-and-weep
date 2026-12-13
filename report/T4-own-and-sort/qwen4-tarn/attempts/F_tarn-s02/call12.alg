begin
integer procedure f(x); integer x;
  begin integer y; y:=x*2; f:=y; end
integer junk;
junk:=f(3);
outinteger(1,junk);
end
