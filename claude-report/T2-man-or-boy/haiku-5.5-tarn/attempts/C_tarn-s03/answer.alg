begin integer k, r;
integer procedure A(k, x1, x2, x3, x4, x5); value k; integer k, x1, x2, x3, x4, x5;
begin integer procedure B; begin k := k - 1; B := A(k, B, x1, x2, x3, x4) end;
begin if k <= 0 then A := x4 + x5 else A := B end;
for k := 0 step 1 until 10 do
begin r := A(k, 2, -3, 1, -1, 4); outinteger(1, r); outstring(1, "\n") end
end
