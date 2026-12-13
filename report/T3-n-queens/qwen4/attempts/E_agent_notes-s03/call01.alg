begin
  integer array c[0:20], d1[0:20], d2[0:40];
  integer count, n;
  procedure try(row, n);
    value row;
    integer row, n;
  begin
    integer col;
    if row > n then
      count := count + 1
    else
      for col := 1 step 1 until n do
        if c[col] = 0 & d1[row + col] = 0 & d2[row - col + n] = 0
        then
          begin
            c[col] := 1; d1[row + col] := 1; d2[row - col + n] := 1;
            try(row + 1, n);
            c[col] := 0; d1[row + col] := 0; d2[row - col + n] := 0
          end
  end;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      try(1, n);
      outinteger(1, n); outterminator(1); outinteger(1, count); outstring(1, "\n")
    end
end
