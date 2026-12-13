begin
 integer procedure g;
 begin
  own integer t;
  t := (25173*t + 13849) % 65536; g := t
 end;
 outinteger(1, g);
 outinteger(1, g);
 outinteger(1, g);
 outinteger(1, (25173*39022 + 13849) % 65536)
end
