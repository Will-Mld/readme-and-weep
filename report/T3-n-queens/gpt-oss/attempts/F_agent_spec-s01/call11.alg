procedure is_even(n); integer n; Boolean is_even;
begin
   is_even := (n - 2*(n ÷ 2) = 0);
end is_even;

begin
   outinteger(1, is_even(4));
   outstring(1, "\n");
end.
