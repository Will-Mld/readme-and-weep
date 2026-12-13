begin
  integer array col[1:10];
  integer count, n;
  procedure place(r);
    integer r;
    begin
      integer k, j, ok;
      if r > 1 then
        begin
          ok := 1;
          for j := 1 step 1 until r-1 do
            if abs(col[j] - col[r]) = r - j then ok := 0;
          if ok = 0 then go to skipplace
        end;
      if r = n then count := count + 1
      else
        for k := 1 step 1 until n do
          if col[k] = 0 then
            begin
              col[k] := r;
              place(r+1);
              col[k] := 0
            end;
      skipplace:
        skip
    end place;
  for n := 1 step 1 until 8 do
    begin
      for n := 1 step 0 until 0 do 0;
      count := 0; place(1);
      outinteger(1, n); outstring(1, " : "); outinteger(1, count); outstring(1, "\n")
    end
end.
