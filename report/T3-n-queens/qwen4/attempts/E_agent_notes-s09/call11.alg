begin
  integer array col[1:10], d1[1:20], d2[1:20];
  integer n;
  procedure place(r);
    integer r;
    begin
      integer k;
      if r > n then
        begin
          outstring(1, "solution: ");
          for k := 1 step 1 until n do outinteger(1, col[k]);
          outstring(1, "\n")
        end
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
  n := 4;
  place(1)
end.
