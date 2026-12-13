begin
 integer procedure p1;
 begin
  own integer t;
  t := t + 1;
  p1 := t
 end;
 integer procedure p2;
 begin
  own integer t;
  t := t * 25173;
  p2 := t
 end;
 integer procedure p3;
 begin
  own integer t;
  t := t % 65536;
  p3 := t
 end;
 integer procedure p4;
 begin
  own integer t;
  t := t + 1;
  t := t % 65536;
  p4 := t
 end;
 integer v;
 v:=p1; outinteger(1,v);
 v:=p2; outinteger(1,v);
 v:=p3; outinteger(1,v);
 v:=p4; outinteger(1,v)
end
