begin
  integer n, total, i;
  Boolean array usedcol[1:10], usedd1[1:20], usedd2[1:20];

  procedure place(nn, r);
    integer nn, r;
  begin
    integer col;
    comment try every column in row r and recurse into row r+1;
    if r > nn then
      total := total + 1
    else
      for col := 1 step 1 until nn do
        if !usedcol[col] & !usedd1[r + col] & !usedd2[r - col + 10] then
        begin
          usedcol[col] := true;
          usedd1[r + col] := true;
          usedd2[r - col + 10] := true;
          place(nn, r + 1);
          usedcol[col] := false;
          usedd1[r + col] := false;
          usedd2[r - col + 10] := false
        end
  end;

  for i := 1 step 1 until 10 do
    usedcol[i] := false;
  for i := 1 step 1 until 20 do
    begin
      usedd1[i] := false;
      usedd2[i] := false
    end;

  for n := 1 step 1 until 10 do
    begin
      total := 0;
      place(n, 1);
      outinteger(1, n);
      outinteger(1, total);
      outstring(1, "\n")
    end
end
