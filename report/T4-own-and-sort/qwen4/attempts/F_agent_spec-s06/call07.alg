begin
 integer procedure f;
 begin
  own integer s;
  s := s+1; f := s
 end;
 integer v;
 v := f();
 outinteger(1,v);
 outinteger(1, f())
end
