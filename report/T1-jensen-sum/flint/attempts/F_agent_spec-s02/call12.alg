begin
  integer procedure f (x) ; integer x;
  f := x*x
  procedure sumf (lo, hi, f) ; integer lo, hi; procedure f;
  begin
    integer k, s;
    s := 0;
    for k := lo step 1 until hi do s := s + f(k);
    sumf := s
  end
  s := sumf (1, 10, f);
  outinteger(1, s)
end
