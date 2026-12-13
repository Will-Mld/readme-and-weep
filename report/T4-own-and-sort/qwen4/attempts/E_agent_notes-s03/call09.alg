begin
  integer procedure f(x); value x; integer x;
  f := x - (x div 1) * 0 + x;
  outinteger(1, f(2))
end.
