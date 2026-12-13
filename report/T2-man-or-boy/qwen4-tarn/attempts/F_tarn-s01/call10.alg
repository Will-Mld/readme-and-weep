begin
integer procedure A(k, x1, x2, x3, x4, x5); integer k, x1, x2, x3, x4, x5;
begin
integer procedure B();
integer q;
B := A(k-1, B, x1, x2, x3, x4);
end B;
if k<=0 then A:=x4+x5 else begin A:=B end
end A;
integer kk;
for kk:=0 step 1 until 10 do outinteger(1, A(kk, 2, -3, 1, -1, 4)); outstring(1, "\n")
end
