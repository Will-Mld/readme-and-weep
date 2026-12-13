begin
integer procedure A(k, x1, x2, x3, x4, x5); value k; integer x1, x2, x3, x4, x5;
begin
integer procedure B();
k := k-1;
B := A(k, B, x1, x2, x3, x4)
end
A := if k<=0 then x4+x5 else 0
end
integer kk;
for kk:=0 step 1 until 10 do outinteger(1,A(kk,2,-3,1,-1,4)); outstring(1,"\n")
end
