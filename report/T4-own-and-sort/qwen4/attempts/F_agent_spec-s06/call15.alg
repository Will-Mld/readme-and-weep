begin
 integer procedure p3;
 begin
  own integer t;
  t := t % 1;
  p3 := t
 end;
 integer procedure p4;
 begin
  own integer t;
  t := t % 65536;
  p4 := t
 end;
 integer procedure p5;
 begin
  own integer t;
  t := t % 2;
  p5 := t
 end;
 integer procedure p6;
 begin
  own integer t;
  t := t % 65536 + 1;
  p6 := t
 end;
 integer v;
 v:=p3; outinteger(1,v);
 v:=p4; outinteger(1,v);
 v:=p5; outinteger(1,v);
 v:=p6; outinteger(1,v)
end
