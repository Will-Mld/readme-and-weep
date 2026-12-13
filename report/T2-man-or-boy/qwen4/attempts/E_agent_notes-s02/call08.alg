begin
  integer procedure P(x); integer x;
    P := x * 2;
  integer procedure Q(a, b); integer a, b;
    Q := a + b;
  outinteger(1, P(3));
  outinteger(1, Q(P(1), 5));
  outstring(1, "\n")
end
