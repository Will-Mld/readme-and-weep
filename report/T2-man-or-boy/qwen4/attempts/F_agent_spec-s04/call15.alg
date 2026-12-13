begin
  integer procedure twice(f, n); procedure f; integer n;
  twice := n + n;
  integer procedure inner;
  inner: begin f := f + 1 end;
  outinteger(1, twice(inner, 21))
end
