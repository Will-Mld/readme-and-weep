begin integer procedure A(j, x1, x2, x3, x4, x5);
value j; integer x1, x2, x3, x4, x5;
begin integer procedure B;
begin j:=j-1; A:=A(j, B, x1, x2, x3, x4) end;
if j<=0 then A:=x4+x5 else A:=B;
integer k;
for k:=0 step 1 until 10 do begin outinteger(1, A(k, 2, -3, 1, -1, 4)); outstring(1, "\n") end
