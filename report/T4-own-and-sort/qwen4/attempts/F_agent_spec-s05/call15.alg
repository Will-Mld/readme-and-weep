begin
  real r; integer i;
  r := 7 % 2; outreal(1, r); outstring(1, "\n");
  r := 7 / 2; outreal(1, r); outstring(1, "\n");
  i := 100000; r := i % 65536; outreal(1, r); outstring(1, "\n");
  outinteger(1, 100000 - (100000 % 65536) * 65536); outstring(1, "\n");
  outinteger(1, 100000 - entier(100000/65536)*65536); outstring(1, "\n")
end
