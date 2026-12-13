begin integer procedure A(k);
integer k;
begin integer procedure B; B:=A(k) end;
if k<=0 then A:=1 else A:=2;
outinteger(1, A(5)); outstring(1, "\n")
end
