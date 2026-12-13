begin
  integer array col[1:10], d1[1:20], d2[1:20];
  integer count, n;
  procedure place(r);
    integer r;
    begin
      integer k;
      if r > n then count := count + 1
      else
        for k := 1 step 1 until n do
          if col[k] = 0 & d1[r+k] = 0 & d2[r-k+10] = 0 then
            begin
              col[k] := 1;
              d1[r+k] := 1;
              d2[r-k+10] := 1;
              place(r+1);
              col[k] := 0;
              d1[r+k] := 0;
              d2[r-k+10] := 0
            end
    end place;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      place(1);
      outinteger(1, n);
      outstring(1, " ");
      outinteger(1, count);
      outstring(1, "\n")
    end
end.
