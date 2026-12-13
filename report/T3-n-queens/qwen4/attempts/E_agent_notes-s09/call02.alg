begin
  integer array a[1:10];
  integer n, total;
  procedure place(r);
    integer r;
    begin
      outinteger(1, r);
      if r < 3 then place(r+1)
    end place;
  place(1);
  outstring(1, "\n");
  n := 0; total := 0;
  for n := 1 step 1 until 5 do
    begin
      place(n);
      outinteger(1, n); outstring(1, " "); outinteger(1, total); outstring(1, "\n")
    end
end.
