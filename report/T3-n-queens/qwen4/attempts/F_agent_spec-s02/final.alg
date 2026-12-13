begin
  integer array col[1:10];
  integer n;
  Boolean procedure ok(c, row);
    value c, row; integer c, row;
    begin
      integer k;
      Boolean res;
      res := true;
      for k := 1 step 1 until row - 1 do
        if (col[k] = c) | (iabs(col[k] - c) = row - k) then res := false;
      ok := res
    end;
  integer procedure solve(row);
    value row; integer row;
    begin
      integer c, s;
      s := 0;
      if row > n then solve := 1
      else begin
        for c := 1 step 1 until n do
          if ok(c, row) then
            begin col[row] := c; s := s + solve(row + 1) end;
        solve := s
      end
    end;
  for n := 1 step 1 until 10 do
    begin outinteger(1, n); outinteger(1, solve(1)); outstring(1, "\n") end
end
