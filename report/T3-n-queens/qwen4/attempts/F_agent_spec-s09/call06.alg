begin
  Boolean array used[1:10], d1[1:20], d2[-10:10];
  integer procedure solve(k, n); value k, n; integer k, n;
    begin
      integer i, cnt;
      cnt := 0;
      outstring(1, "enter k="); outinteger(1, k); outstring(1, "\n");
      for i := 1 step 1 until n do
        if !used[i] & !d1[k+i] & !d2[k-i] then
          begin
            used[i] := d1[k+i] := d2[k-i] := true;
            cnt := cnt + solve(k+1, n);
            used[i] := d1[k+i] := d2[k-i] := false
          end;
      outstring(1, "exit k="); outinteger(1, k);
      outstring(1, " cnt="); outinteger(1, cnt); outstring(1, "\n");
      solve := cnt
    end;
  integer i;
  outinteger(1, solve(0, 4));
  outstring(1, "\n")
end
