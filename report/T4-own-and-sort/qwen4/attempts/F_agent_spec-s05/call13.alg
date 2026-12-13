begin
  integer x;
  x:=0; outinteger(1, x%65536); outstring(1, "\n");
  x:=1; outinteger(1, x%65536); outstring(1, "\n");
  x:=65535; outinteger(1, x%65536); outstring(1, "\n");
  x:=65537; outinteger(1, x%65536); outstring(1, "\n");
  x:=100000; outinteger(1, x%65536); outstring(1, "\n");
  x:=100000; outinteger(1, x%1000); outstring(1, "\n");
  x:=100000; outinteger(1, x%999); outstring(1, "\n");
  x:=100000; outinteger(1, x%34464); outstring(1, "\n")
end
