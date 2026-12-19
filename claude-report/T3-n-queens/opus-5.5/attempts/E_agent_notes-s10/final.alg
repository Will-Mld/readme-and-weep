begin
  integer n, count;
  Boolean array col[1:10], diag[2:20], anti[-9:9];

  procedure place(row);
    value row; integer row;
    begin
      integer c;
      if row > n then count := count + 1
      else
        for c := 1 step 1 until n do
          if !col[c] & !diag[row + c] & !anti[row - c] then
          begin
            col[c] := diag[row + c] := anti[row - c] := true;
            place(row + 1);
            col[c] := diag[row + c] := anti[row - c] := false
          end
    end place;

  for n := 1 step 1 until 10 do col[n] := false;
  for n := 2 step 1 until 20 do diag[n] := false;
  for n := -9 step 1 until 9 do anti[n] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
