begin
  procedure Q(p) Result: (R); integer p, R; begin R := p; end Q;
  procedure F(f) Result: (R); procedure f; integer R; begin R := f; end F;
  outinteger(1, F(5));
  stop
end
