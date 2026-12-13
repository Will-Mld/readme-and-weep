begin
  integer procedure fact(k); value k; integer k;
    fact := if k <= 1 then 1 else k * fact(k-1);
  outinteger(1, fact(5));
  outstring(1, "\n")
end
