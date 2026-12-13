begin
  integer i, j, k;
  i := 7 % 2;
  outinteger(1, i); outstring(1, "\n");
  j := entier(7.0 % 2.0);
  outinteger(1, j); outstring(1, "\n");
  procedure p(f);
    Boolean procedure f;
    begin
      k := 1;
      while k < 5 & f(k) do
        k := k + 1;
      outinteger(1, k); outstring(1, "\n")
    end p;
  Boolean procedure tr(x); value x; integer x; tr := x < 3;
  p(tr);
  i := 25173; j := 39022;
  outinteger(1, i * j); outstring(1, "\n")
end
