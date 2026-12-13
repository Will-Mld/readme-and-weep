begin
  integer array pos[1:10];
  integer n, count, c, j, ok;
  procedure place(k);
    value k; integer k;
    begin
      integer ci;
      for ci := 1 step 1 until n do
        begin
          ok := 1;
          for j := 1 step 1 until k - 1 do
            if pos[j] = ci \/ abs(pos[j] - ci) = k - j then ok := 0;
          if ok = 1 then
            begin
              pos[k] := ci;
              if k = n then count := count + 1 else place(k + 1)
            end
        end
    end place;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      place(1);
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n")
    end
end.
