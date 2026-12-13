begin
 integer procedure f;
 begin
  own integer s;
  s := s+1; f := s
 end;
 integer procedure g;
 begin
  own integer t;
  t := (25173*t + 13849) % 65536; g := t
 end;
 integer i, v;
 for i:=1 step 1 until 5 do
  begin v:=f(); outinteger(1,v); v:=g(); outinteger(1,v) end
end
