begin
  integer n, count, i;
  Boolean array colused[1:10], d1[2:20], d2[-10:10];

  procedure place(r, n); value r, n; integer r, n;
  begin
    integer c;
    if r > n then count := count + 1
    else
    begin
      for c := 1 step 1 until n do
        if !colused[c] & !d1[r+c] & !d2[r-c] then
        begin
          colused[c] := true;
          d1[r+c] := true;
          d2[r-c] := true;
          place(r+1, n);
          colused[c] := false;
          d1[r+c] := false;
          d2[r-c] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 10 do colused[i] := false;
    for i := 2 step 1 until 20 do d1[i] := false;
    for i := -10 step 1 until 10 do d2[i] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
