program queens;
  integer n, count;
  integer colUsed[1:10];
  integer diag1[1:20];
  integer diag2[1:20];

  procedure search(r);
    if r > n then
      count := count + 1
    else
      tryRow(r, 1)
  end

  procedure tryRow(r, c);
    if (colUsed[c] = 0) & (diag1[r - c + n] = 0) & (diag2[r + c] = 0) then
      begin
        colUsed[c] := 1;
        diag1[r - c + n] := 1;
        diag2[r + c] := 1;
        search(r + 1);
        colUsed[c] := 0;
        diag1[r - c + n] := 0;
        diag2[r + c] := 0;
      end
    if c < n then
      tryRow(r, c + 1)
  end

  begin
    for n := 1 to 10 do
      begin
        count := 0;
        search(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n");
      end
  end
end
