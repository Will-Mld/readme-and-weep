begin
  integer array col[1:40], d1[1:40], d2[1:40];
  integer n, count, i;
  procedure place(row);
    integer row;
  begin
    integer cc;
    if row > n then
      count := count + 1
    else
      for cc := 1 step 1 until n do
        if col[cc] = 0 & d1[row + cc] = 0 & d2[row - cc + 20] = 0 then
        begin
          col[cc] := 1;
          d1[row + cc] := 1;
          d2[row - cc + 20] := 1;
          place(row + 1);
          col[cc] := 0;
          d1[row + cc] := 0;
          d2[row - cc + 20] := 0
        end
  end;
  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 40 do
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
