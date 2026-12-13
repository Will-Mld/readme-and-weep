begin
  integer procedure P(f); procedure f; P := f() + 1;
  integer procedure B; B: begin P := 3 end;
  outinteger(1, P(B))
end
