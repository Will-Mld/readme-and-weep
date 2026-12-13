begin
  integer procedure F(n);
    integer n;
    F := if n <= 1 then 1 else n * F(n - 1);
  outinteger(1, F(5));
  outstring(1, "\n")
end
