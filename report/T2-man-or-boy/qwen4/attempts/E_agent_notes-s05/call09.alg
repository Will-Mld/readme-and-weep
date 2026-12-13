begin
  integer n; n := 0;
  integer procedure F;
  begin n := n + 1; F := n end;
  integer procedure P(x);
  integer x;
  P := x + x;
  outinteger(1, P(F));
  outstring(1, "\n");
  outinteger(1, n)
end
