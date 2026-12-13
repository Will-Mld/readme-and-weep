begin integer procedure A(k,x1,x2,x3,x4,x5); integer k,x1,x2,x3,x4,x5;
begin
integer procedure GB(); integer procedure F(); integer procedure GG(); GG:=A(k,GB,x1,x2,x3,x4);
F:=GG(0); GB:=F;
A:=if k<=0 then x4+x5 else F
end;
begin integer kk;
for kk:=0 step 1 until 10 do begin outinteger(1,A(kk,2,-3,1,-1,4)); outstring(1,"\n") end
end
end
