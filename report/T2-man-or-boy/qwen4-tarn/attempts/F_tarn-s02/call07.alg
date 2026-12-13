begin integer procedure A(k);
integer k;
begin integer procedure B; begin k:=k-1; B:=A(k) end B;
if k<=0 then A:=1 else A:=2;
A: outinteger(1, A(5)); outstring(1, "\n")
end
