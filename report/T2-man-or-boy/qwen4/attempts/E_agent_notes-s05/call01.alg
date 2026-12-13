begin
  integer procedure fact(n);
  value n; integer n;
  fact := if n <= 1 then 1 else n * fact(n - 1);
  outinteger(1, fact(10));
  outstring(1, "\n")
end
