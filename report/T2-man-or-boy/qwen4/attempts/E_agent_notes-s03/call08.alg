begin
  integer procedure f(x); value x; integer x;
    f: if x <= 0 then f := 1 else f := x * f(x-1);
  outinteger(1, f(5)); outstring(1, "\n")
end
