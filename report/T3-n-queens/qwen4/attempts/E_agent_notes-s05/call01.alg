begin
  integer array col[1:10], d1[1:19], d2[1:19];
  integer n, count;
  procedure place(row);
    integer row;
  begin
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if col[c] = 0 & d1[row + c] = 0 & d2[row - c + 10] = 0 then
        begin
          col[c] := 1;
          d1[row + c] := 1;
          d2[row - c + 10] := 1;
          place(row + 1);
          col[c] := 0;
          d1[row + c] := 0;
          d2[row - c + 10] := 0
        end
  end;
  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 10 do
    begin
      col[i] := 0
    end;
    for i := 1 step 1 until 19 do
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
