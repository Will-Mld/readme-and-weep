begin integer procedure A(k);
integer k;
if k<=0 then A:=1 else A:=2;
begin integer procedure B(z); integer z; B:=A(3); outinteger(1, B) end;
outinteger(1, A(5)); outstring(1, "\n")
end B
