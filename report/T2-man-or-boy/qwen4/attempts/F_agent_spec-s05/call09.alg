begin
  integer procedure P(n); value n; integer n;
  begin
    n := n + 100;
    outinteger(1, n)
  end;
  integer i;
  i := 5;
  P(i);
  outinteger(1, i);
  outstring(1, "\n")
end
