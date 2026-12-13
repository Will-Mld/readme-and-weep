begin
  integer procedure F(k); integer k;
    F := (if k <= 0 then 1 else k * F(k-1));
  outinteger(1, F(10)); outstring(1, "\n")
end
