begin
  integer n, count, i;
  Boolean array col[1:10], d1[2:20], d2[-9:9];

  procedure place(row); value row; integer row;
  begin
    integer c;
    if row > n then count := count + 1
    else
    begin
      for c := 1 step 1 until n do
      begin
        if !col[c] & !d1[row + c] & !d2[row - c] then
        begin
          col[c] := true;
          d1[row + c] := true;
          d2[row - c] := true;
          place(row + 1);
          col[c] := false;
          d1[row + c] := false;
          d2[row - c] := false
        end
      end
    end
  end;

  for i := 1 step 1 until 10 do col[i] := false;
  for i := 2 step 1 until 20 do d1[i] := false;
  for i := -9 step 1 until 9 do d2[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
