begin
  integer s;
  s := 1;
  outinteger(1, s); outstring(1, "\n");
  s := (25173 * s + 13849); outinteger(1, s); outstring(1, "\n");
  s := 39022 % 65536; outinteger(1, s); outstring(1, "\n");
  s := 25173 % 65536; outinteger(1, s); outstring(1, "\n");
  s := 65536 % 10; outinteger(1, s); outstring(1, "\n");
  s := 39022 % 100; outinteger(1, s); outstring(1, "\n")
end
