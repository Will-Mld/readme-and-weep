begin
  integer n, count;
  integer array col[1:10];

  Boolean procedure safe(c, r);
    value c, r; integer c, r;
    Boolean s; integer j;
    s := true;
    for j := 1 step 1 until r - 1 do
      if (col[j] = c) | (iabs(col[j] - c) = r - j) then s := false;
    safe := s;

  procedure try(r);
    value r; integer r;
  begin
    integer c;
    if r > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if safe(c, r) then
          begin
            col[r] := c;
            try(r + 1)
          end
  end;

  for n := 1 step 1 until 10 do
    begin
      count := 0;
      try(1);
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n")
    end
end
