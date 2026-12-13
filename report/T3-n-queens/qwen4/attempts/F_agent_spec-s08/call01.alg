begin
  integer array col[1:10];

  integer procedure placecount(n, row); value n, row;
    integer n, row;
    begin integer c, s, j, tot;
      tot := 0;
      if row > n then
        placecount := 1
      else
        for c := 1 step 1 until n do
          begin
            j := 1; s := 1;
            for j := 1 step 1 until row - 1 do
              if col[j] = c \/ row - j = iabs(c - col[j]) then s := 0;
            if s = 1 then
              begin
                col[row] := c;
                tot := tot + placecount(n, row + 1)
              end
          end;
      placecount := tot
    end;

  integer n;
  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, placecount(n, 1));
      outstring(1, "\n")
    end
end
