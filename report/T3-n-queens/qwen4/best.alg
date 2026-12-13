comment Counts, for every n = 1, 2, ..., 10, the number of placements of n non-attacking queens on an n x n board, using recursive backtracking;
begin
  Boolean array dc[1:20];
  Boolean array dp[1:20];
  Boolean array dm[1:20];
  integer n, i;

  integer procedure solve(row);
    value row;
    integer row;
  begin
    integer t, c;
    t := 0;
    if row > n then
      t := 1
    else
      begin
        for c := 1 step 1 until n do
          if (!dc[c]) & (!dp[row + c]) & (!dm[row - c + 10]) then
            begin
              dc[c] := true;
              dp[row + c] := true;
              dm[row - c + 10] := true;
              t := t + solve(row + 1);
              dc[c] := false;
              dp[row + c] := false;
              dm[row - c + 10] := false
            end
      end;
    solve := t
  end;

  for i := 1 step 1 until 20 do
    begin
      dc[i] := false;
      dp[i] := false;
      dm[i] := false
    end;

  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, solve(1));
      outstring(1, "\n")
    end
end.
