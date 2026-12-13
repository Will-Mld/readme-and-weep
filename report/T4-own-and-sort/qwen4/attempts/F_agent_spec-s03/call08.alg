begin
  integer x; integer procedure d(a,b); value a,b; integer a,b; d := a ÷ b;
  x := d(100, 3); outinteger(1, x);
  x := d(-7, 2); outinteger(1, x);
  x := d(7, -2); outinteger(1, x);
  x := d(-7, -2); outinteger(1, x);
  x := 39022; outinteger(1, x ÷ 65536);
  outstring(1,"\n")
end
