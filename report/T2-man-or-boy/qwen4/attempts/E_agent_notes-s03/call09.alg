begin
  integer procedure f(x); value x; integer x;
    begin f := if x <= 0 then 1 else x * f(x-1) end;
  outinteger(1, f(5)); outstring(1, "\n")
end
