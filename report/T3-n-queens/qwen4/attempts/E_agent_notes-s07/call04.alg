begin
  Boolean array col[0:10], d1[0:20], d2[0:20];
  integer total, n;

  procedure solve(k);
    value k; integer k;
  begin
    integer c;
    for c := 1 step 1 until n do
      if !col[c] & !d1[c-k+10] & !d2[c+k] then
      begin
        outstring(1, "try "); outinteger(1, c); outstring(1, " k="); outinteger(1, k); outstring(1, "\n");
        col[c] := true; d1[c-k+10] := true; d2[c+k] := true;
        if k = n then total := total + 1
        else solve(k+1);
        col[c] := false; d1[c-k+10] := false; d2[c+k] := false
      end
  end solve;

  n := 4;
  total := 0;
  solve(n);
  outinteger(1, total);
  outstring(1, "\n")
end.
