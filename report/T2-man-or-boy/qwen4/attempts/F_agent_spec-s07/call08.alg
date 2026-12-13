begin
integer procedure A(k,x1,x2,x3,x4,x5); value k; integer k,x1,x2,x3,x4,x5;
begin
integer procedure B;
B := A(k-1, B, x1,x2,x3,x4);
outinteger(1,k);
A := if k<=0 then x4+x5 else B
end;
begin integer i;
outinteger(1, A(4,2,-3,1,-1,4)); outstring(1, "\n")
end
end
