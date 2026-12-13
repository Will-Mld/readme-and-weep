begin
  Boolean array used[1:10], d1[1:20], d2[-10:10];
  integer procedure solve(k, n); value k, n; integer k, n;
    begin
      integer i, cnt;
      cnt := 0;
      for i := 1 step 1 until n do
        begin
          outstring(1, "k="); outinteger(1, k);
          outstring(1, " i="); outinteger(1, i);
          outstring(1, " u1="); outinteger(1, if used[1] then 1 else 0);
          outstring(1, " d1[k+i]="); outinteger(1, if d1[k+i] then 1 else 0);
          outstring(1, " d2[k-i]="); outinteger(1, if d2[k-i] then 1 else 0);
          outstring(1, "\n");
          if !used[i] & !d1[k+i] & !d2[k-i] then
            begin
              used[i] := d1[k+i] := d2[k-i] := true;
              cnt := cnt + solve(k+1, n);
              used[i] := d1[k+i] := d2[k-i] := false
            end
        end;
      solve := cnt
    end;
  outinteger(1, solve(0, 2));
  outstring(1, "\n")
end
