procedure iseven(n); integer n; Boolean iseven;
begin
   iseven := (n - 2*(n % 2) = 0);
end iseven;

begin
   outinteger(1, iseven(4));
   outstring(1, "\n");
end.
