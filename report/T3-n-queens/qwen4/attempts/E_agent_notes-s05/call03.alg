begin
  integer array col[1:40], d1[1:40], d2[1:40];
  integer n, count, i, row, c;
  procedure place(row);
    integer row;
  begin
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if col[c] = 0 & d1[row + c] = 0 & d2[row - c + 20] = 0 then
        begin
          col[c] := 1;
          d1[row + c] := 1;
          d2[row - c + 20] := 1;
          place(row + 1);
          col[c] := 0;
          d1[row + c] := 0;
          d2[row - c + 20] := 0
        end
  end;
  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 10 do
      col[i] := 0;
    for i := 1 step 1 until 40 do
    begin
      d1[i] := 0;
      d2[i] := 0
    end;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
