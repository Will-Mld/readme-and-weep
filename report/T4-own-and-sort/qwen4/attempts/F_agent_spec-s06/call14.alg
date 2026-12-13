begin
 integer procedure p3;
 begin
  own integer t;
  t := t % 65536;
  p3 := t
 end;
 integer procedure p4;
 begin
  own integer t;
  t := (25173*t + 13849) % 65536;
  p4 := t
 end;
 integer v;
 v:=p3; outinteger(1,v);
 v:=p3; outinteger(1,v);
 v:=p4; outinteger(1,v)
end
