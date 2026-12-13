begin
  integer array pos[1:10];
  integer procedure count(k, n, usecheck);
    value k, n, usecheck; integer k, n, usecheck;
    begin
      integer total, c, j, ok, d;
      if k > n then count := 1
      else
        begin
          total := 0;
          for c := 1 step 1 until n do
            begin
              ok := 1;
              if usecheck = 1 then
                for j := 1 step 1 until k-1 do
                  begin
                    d := abs(pos[j]-c);
                    if (pos[j] = c) | (d = k-j) then ok := 0
                  end;
              if ok = 1 then
                begin pos[k] := c; total := total + count(k+1, n, usecheck) end
            end;
          count := total
        end
    end;
  outinteger(1, count(1, 4, 0));
  outstring(1, "\n");
  outinteger(1, count(1, 4, 1));
  outstring(1, "\n")
end
