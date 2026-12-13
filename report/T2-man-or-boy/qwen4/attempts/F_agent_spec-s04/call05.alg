begin
  integer procedure outer(k); value k; integer k;
  integer procedure inner; inner: begin k := k-1 end;
  inner; outinteger(1, k)
end
