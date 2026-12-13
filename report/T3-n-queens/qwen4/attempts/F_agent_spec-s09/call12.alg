begin
  Boolean array used[1:10], d1[1:20], d2[-10:10];
  integer procedure solve(k, n); value k, n; integer k, n;
    begin
      integer i, cnt;
      cnt := 0;
      if k >= n then
        solve := 1
      else
        begin
          for i := 1 step 1 until n do
            if !used[i] & !d1[k+i] & !d2[k-i] then
              begin
                used[i] := d1[k+i] := d2[k-i] := true;
                cnt := cnt + solve(k+1, n);
                used[i] := d1[k+i] := d2[k-i] := false
              end;
          solve := cnt
        end
    end;
  integer n, i;
  for n := 1 step 1 until 10 do
    begin
      for i := 1 step 1 until 10 do used[i] := false;
      for i := 1 step 1 until 20 do d1[i] := false;
      for i := -10 step 1 until 10 do d2[i] := false;
      outinteger(1, n);
      outinteger(1, solve(0, n));
      outstring(1, "\n")
    end
end
