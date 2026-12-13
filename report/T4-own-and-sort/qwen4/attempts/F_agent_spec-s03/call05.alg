begin
  integer x;
  x := 25173*1 + 13849; outinteger(1, x);
  x := x % 65536; outinteger(1, x);
  x := 5; x := x % 3; outinteger(1, x);
  x := 65536; x := x % 65536; outinteger(1, x);
  outstring(1,"\n")
end
