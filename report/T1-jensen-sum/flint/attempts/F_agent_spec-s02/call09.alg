begin
  procedure f (x) integer x; f := x*x;
  integer k, s;
  s := 0;
  for k := 1 step 1 until 10 do s := s + f(k);
  outinteger(1, s);
end
