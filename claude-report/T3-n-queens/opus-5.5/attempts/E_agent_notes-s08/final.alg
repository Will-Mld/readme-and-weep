begin
  integer n, count;
  integer array q[1:10];

  Boolean procedure safe(r, c);
    value r, c; integer r, c;
  begin
    integer i;
    safe := true;
    for i := 1 step 1 until r - 1 do
      if q[i] = c | iabs(q[i] - c) = r - i then
      begin
        safe := false;
        goto done
      end;
  done:
  end safe;

  procedure place(r);
    value r; integer r;
  begin
    integer c;
    if r > n then count := count + 1
    else
      for c := 1 step 1 until n do
        if safe(r, c) then
        begin
          q[r] := c;
          place(r + 1)
        end
  end place;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
