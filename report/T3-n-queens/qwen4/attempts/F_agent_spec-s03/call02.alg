begin
  integer array pos[1:10];
  integer n;
  integer procedure place(k, n);
    value k, n; integer k, n;
    begin
      integer total, c, j, ok;
      total := 0;
      for c := 1 step 1 until n do
        begin
          ok := 1;
          for j := 1 step 1 until k-1 do
            if (pos[j] = c) | (abs(pos[j]-c) = k-j) then ok := 0;
          if ok = 1 then
            begin pos[k] := c; total := total + place(k+1, n) end
        end;
      place := total
    end;
  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, place(1, n));
      outstring(1, "\n")
    end
end
