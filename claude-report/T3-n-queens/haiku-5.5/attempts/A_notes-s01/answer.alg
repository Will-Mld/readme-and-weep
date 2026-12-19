begin
  integer n, count;
  integer array col[1:10];

  Boolean procedure safe(r, c);
    value r, c;
    integer r, c;
  begin
    integer i;
    Boolean ok;
    ok := true;
    for i := 1 step 1 until r - 1 do
      if col[i] = c or abs(col[i] - c) = r - i then
        ok := false;
    safe := ok
  end;

  procedure place(row, size);
    value row, size;
    integer row, size;
  begin
    integer c;
    if row > size then
      count := count + 1
    else
      for c := 1 step 1 until size do
        if safe(row, c) then
        begin
          col[row] := c;
          place(row + 1, size)
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
