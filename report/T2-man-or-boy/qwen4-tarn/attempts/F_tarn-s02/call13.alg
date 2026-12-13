begin integer procedure A(k, p);
integer k; integer p;
if k<=0 then A:=1 else A:=2;
begin integer procedure B(z); B:=A(3, 7); outinteger(1, A(k=3, B)) end;
outinteger(1, A(5, 0)); outstring(1, "\n")
end
