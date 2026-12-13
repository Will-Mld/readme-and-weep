begin
  procedure sumf (lo, hi, f) ;
  integer k, s;
  s := 0;
  for k := lo step 1 until hi do s := s + f;
  sumf := s;
end
end
