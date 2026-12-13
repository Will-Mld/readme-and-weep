begin
  integer array col, d1, d2 [1:20];
  integer n, count;
  procedure try(r);
    integer r;
    begin
      integer c;
      for c := 1 step 1 until n do
        if col[c] = 0 & d1[r+c] = 0 & d2[r-c+10] = 0 then
          begin
            col[c] := 1; d1[r+c] := 1; d2[r-c+10] := 1;
            if r = n then
              count := count + 1
            else
              try(r+1);
            col[c] := 0; d1[r+c] := 0; d2[r-c+10] := 0
          end
    end;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      try(1);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
    end
end
