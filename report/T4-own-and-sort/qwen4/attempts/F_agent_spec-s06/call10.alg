begin
 integer procedure g;
 begin
  own integer t;
  t := t + 1;
  t := t * 25173;
  t := t + 13849;
  t := t % 65536;
  g := t
 end;
 outinteger(1, g);
 outinteger(1, g);
 outinteger(1, g)
end
