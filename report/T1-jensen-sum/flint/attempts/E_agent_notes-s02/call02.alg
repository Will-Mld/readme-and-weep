procedure f(i); f := i * i; end;
procedure Sum(L, U, F);
  integer i, s;
  s := 0;
  for i := L to U do s := s + F(i);
  Sum := s;
end;
begin
  integer x;
  x := Sum(1, 10, f);
  outinteger(1, x);
  stop;
end.
