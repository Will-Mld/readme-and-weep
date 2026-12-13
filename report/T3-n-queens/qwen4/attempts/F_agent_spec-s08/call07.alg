begin
  integer array col[1:10];

  integer procedure placecount(n, row); value n, row;
    integer n, row;
    begin integer c, s, j, tot;
      tot := 0;
      outinteger(1, row); outstring(1, " ");
      if row > n then
        placecount := 1
      else
        for c := 1 step 1 until n do
          begin
            s := 1;
            for j := 1 step 1 until row - 1 do
              if col[j] = c | row - j = iabs(c - col[j]) then s := 0;
            outstring(1, "c"); outinteger(1, c); outstring(1, " s"); outinteger(1, s);
            if s = 1 then
              begin
                col[row] := c;
                tot := tot + placecount(n, row + 1)
              end
          end;
      outstring(1, "ret"); outinteger(1, tot);
      placecount := tot
    end;

  outinteger(1, placecount(4, 1));
  outstring(1, "\n")
end
