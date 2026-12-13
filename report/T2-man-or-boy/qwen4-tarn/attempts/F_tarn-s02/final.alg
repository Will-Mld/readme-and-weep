begin integer procedure A(j, x1, x2, x3, x4, x5);
value j; integer j, x1, x2, x3, x4, x5;
if j<=0 then A:=x4+x5 else A:=A(j-1, x1, x2, x3, x4, x5);
integer k;
for k:=0 step 1 until 10 do begin outinteger(1, A(k, 2, -3, 1, -1, 4)); outstring(1, "\n") end
