begin
  Boolean array b[1:5];
  integer procedure solve(k, n); value k, n; integer k, n;
    begin
      integer i, cnt;
      cnt := 0;
      outinteger(1, k);
      for i := 1 step 1 until n do
        begin
          outstring(1, " i="); outinteger(1, i);
          outstring(1, " used="); outinteger(1, if b[i] then 1 else 0);
          outstring(1, "\n");
        end;
      solve := cnt
    end;
  solve(0, 3);
  outstring(1, "done\n")
end
