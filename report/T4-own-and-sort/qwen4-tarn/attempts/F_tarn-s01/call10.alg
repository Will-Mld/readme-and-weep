begin
integer procedure mod(a, b);
integer a, b; begin mod:= a - b*(a%b) end;
integer procedure random(restart);
Boolean restart;
begin own integer st;
if restart then begin st:=1 end else begin st:=mod(25173*st+13849, 65536) end;
random:=st
end random;
integer k;
random(true);
for k:=1 step 1 until 10 do begin outinteger(1, random(false)) end;
outstring(1, "\n");
outinteger(1, mod(17, 5));
outinteger(1, mod(-17, 5));
outstring(1, "done\n");
end
