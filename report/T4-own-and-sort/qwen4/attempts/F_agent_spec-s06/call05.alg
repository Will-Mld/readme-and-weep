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
 integer i;
 for i:=1 step 1 until 5 do
  begin outinteger(1,f()); outinteger(1,g()) end;
 outinteger(1, 25173*1+13849);
 outinteger(1, (25173*1+13849) % 65536)
end
