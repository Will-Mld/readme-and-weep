begin
  integer array col[1:10], nxt[1:10];
  integer n, row, c, j, s, count;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      row := 1;
      nxt[1] := 0;
    nextrow:
      nxt[row] := nxt[row] + 1;
      c := nxt[row];
      s := 1;
      j := 1;
    checkj:
      if j <= row - 1 then
        begin
          if col[j] = c | row - j = iabs(c - col[j]) then s := 0;
          j := j + 1;
          goto checkj
        end;
      if c <= n then
        if s = 1 then
          begin
            col[row] := c;
            if row < n then
              begin
                row := row + 1;
                nxt[row] := 0;
                goto nextrow
              end
            else
              begin
                count := count + 1;
                goto backtrack
              end
          end;
    backtrack:
      row := row - 1;
      if row > 0 then goto nextrow;
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n")
    end
end
