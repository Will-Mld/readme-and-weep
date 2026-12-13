begin
  integer procedure outer(k); value k; integer k;
  integer procedure inner; inner: begin k := k-1; outer := 7 end;
  outer := inner
end
outinteger(1, outer(0))
