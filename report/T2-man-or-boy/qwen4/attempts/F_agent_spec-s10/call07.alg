begin integer procedure A(k,x1,x2,x3,x4,x5); integer k,x1,x2,x3,x4,x5;
begin
integer procedure B(z); integer z; B:=A(k,B,x1,x2,x3,x4);
A:=if k<=0 then x4+x5 else B
end;
integer kk;
for kk:=0 step 1 until 10 do begin outinteger(1,A(kk,2,-3,1,-1,4)); outstring(1,"\n") end
end
