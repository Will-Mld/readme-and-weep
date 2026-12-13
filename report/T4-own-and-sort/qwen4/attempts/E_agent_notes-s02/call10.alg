begin
integer procedure f(x);
value x; integer x;
begin
  own integer s;
  outinteger(1, s);
  s := s + x;
  f := s
end f;
begin
  outinteger(1, f(1)); outstring(1, "\n");
  outinteger(1, f(2)); outstring(1, "\n");
  outinteger(1, f(3)); outstring(1, "\n")
end
end
