begin
  integer procedure twice(f, n); procedure f; integer n;
  twice := n + n;
  integer procedure g; g: begin end;
  outinteger(1, twice(g, 21))
end
