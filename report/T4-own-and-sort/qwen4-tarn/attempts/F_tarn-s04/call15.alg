begin
integer procedure f(p);
  integer p;
  begin own integer w;
  w := p;
  f := w
end;
integer kk;
kk := f(3);
outinteger(1, kk);
outstring(1, "\n")
end
