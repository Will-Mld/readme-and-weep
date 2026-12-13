begin
  integer procedure F(n); value n; integer n;
    F: if n <= 0 then F := 1 else F := n * F(n-1);
  begin
    integer m;
    for m := 0 step 1 until 5 do outinteger(1, F(m))
  end
end
