integer procedure random(restart); Boolean restart;
begin
 own integer state;
 if restart then
  begin state:=1; random:=1 end
 else
  begin state := (25173*state + 13849) % 65536; random:=state end
end;

begin
 integer i;
 random(true);
 for i:=1 step 1 until 20 do
  begin outinteger(1,random(false)) end;
 outstring(1,"\n");
 outinteger(1,random(false));
 outinteger(1,random(true));
 outinteger(1,random(false))
end
