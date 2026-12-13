begin
 integer procedure p2;
 begin
  own integer t;
  t := t * 25173;
  p2 := t
 end;
 integer procedure p3;
 begin
  own integer t;
  t := 3;
  t := t % 65536;
  p3 := t
 end;
 integer v;
 v:=p2; outinteger(1,v);
 v:=p2; outinteger(1,v);
 v:=p3; outinteger(1,v)
end
