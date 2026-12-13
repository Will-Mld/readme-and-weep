begin
  integer array col[1:10];
  integer count, n;
  procedure place(r);
    integer r;
    begin
      integer k, j, ok, used;
      ok := 1; used := 0;
      if r > 1 then
        begin
          for j := 1 step 1 until r-1 do
            if abs(col[j] - col[r]) = r - j then ok := 0
        end;
      if r = n then ok := 0;
      if ok = 1 then count := count + 1
      else ok := 1;
      if ok = 0 then begin end
      else
        for k := 1 step 1 until n do
          if col[k] = 0 then
            begin
              col[k] := r;
              place(r+1);
              col[k] := 0
            end
    end place;
  for n := 1 step 1 until 8 do
    begin
      count := 0; place(1);
      outinteger(1, n); outstring(1, " : "); outinteger(1, count); outstring(1, "\n")
    end
end.
