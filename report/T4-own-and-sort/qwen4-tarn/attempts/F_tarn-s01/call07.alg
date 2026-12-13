begin
integer procedure random(restart);
Boolean restart;
begin own integer st;
if restart then begin st:=1 end else begin st:=(25173*st+13849)%65536 end;
random:=st
end random;
integer k, x;
random(true);
x:=random(false); outinteger(1, x);
x:=random(false); outinteger(1, x);
x:=random(false); outinteger(1, x);
outinteger(1, 25173*1+13849);
outinteger(1, 39022%65536);
outinteger(1, 65535%7);
end
