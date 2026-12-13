begin
  integer array col[1:10], d1[1:10], d2[0:20];
  integer n, total;

  procedure place(row, n);
    value row, n; integer row, n;
  begin
    integer c;
    for c := 1 step 1 until n do
      if col[c] = 0 & d1[row + c] = 0 & d2[row - c + 10] = 0 then
      begin
        col[c] := 1; d1[row + c] := 1; d2[row - c + 10] := 1;
        if row = n then total := total + 1
        else place(row + 1, n);
        col[c] := 0; d1[row + c] := 0; d2[row - c + 10] := 0
      end
  end place;

  for n := 1 step 1 until 10 do
  begin
    total := 0;
    place(1, n);
    outinteger(1, n); outterminator(1); outinteger(1, total); outstring(1, "\n")
  end
end.
