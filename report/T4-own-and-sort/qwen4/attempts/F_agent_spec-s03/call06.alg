begin
  integer x;
  x := 100; outinteger(1, x % 10);
  x := 39022; outinteger(1, x % 65536);
  x := 39022; outinteger(1, x % 39022);
  x := 70000; outinteger(1, x % 65536);
  x := 39022; outinteger(1, x % 65535);
  outstring(1,"\n")
end
