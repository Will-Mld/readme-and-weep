begin
  integer total;
  Boolean array col[0:10];
  procedure solve(k);
    value k; integer k;
  begin
    integer c;
    total := total + 1;
    for c := 1 step 1 until 3 do
      if !col[c] then
      begin
        col[c] := true;
        if k = 3 then total := total + 100 else solve(k+1);
        col[c] := false
      end
  end solve;
  total := 0;
  solve(1);
  outinteger(1, total);
  outstring(1, "\n")
end.
