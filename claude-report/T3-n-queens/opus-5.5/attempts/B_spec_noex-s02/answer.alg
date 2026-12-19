begin
  integer n, count, i;
  Boolean array col[1:10], diag[2:20], anti[-9:9];

  procedure place(row);
    value row;
    integer row;
  begin
    integer c;
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !diag[row + c] & !anti[row - c] then
        begin
          col[c] := true;
          diag[row + c] := true;
          anti[row - c] := true;
          place(row + 1);
          col[c] := false;
          diag[row + c] := false;
          anti[row - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    diag[i] := false;
  for i := -9 step 1 until 9 do
    anti[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
