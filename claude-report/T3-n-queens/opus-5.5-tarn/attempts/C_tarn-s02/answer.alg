begin
  integer n, count, i;
  Boolean array c[1:10], d[2:20], e[-9:9];

  procedure place(r); value r; integer r;
  begin
    integer j;
    if r > n then count := count + 1
    else
      for j := 1 step 1 until n do
        if !c[j] & !d[r+j] & !e[r-j] then
        begin
          c[j] := true;
          d[r+j] := true;
          e[r-j] := true;
          place(r+1);
          c[j] := false;
          d[r+j] := false;
          e[r-j] := false
        end
  end;

  for i := 1 step 1 until 10 do c[i] := false;
  for i := 2 step 1 until 20 do d[i] := false;
  for i := -9 step 1 until 9 do e[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
