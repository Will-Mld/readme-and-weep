begin
  integer n;
  array 1 .. 10 of Boolean: colUsed;
  array 1 .. 20 of Boolean: diag1Used, diag2Used;

  procedure countQueens(row: integer): integer;
  begin
    if row > n then
      countQueens := 1
    else
    begin
      integer c, sum;
      sum := 0;
      for c := 1 step 1 until n do
        if !colUsed[c] and !diag1Used[row - c + n] and !diag2Used[row + c] then
        begin
          colUsed[c] := true;
          diag1Used[row - c + n] := true;
          diag2Used[row + c] := true;
          sum := sum + countQueens(row + 1);
          colUsed[c] := false;
          diag1Used[row - c + n] := false;
          diag2Used[row + c] := false
        end;
      countQueens := sum
    end
  end;

  var i, j, ans: integer;

  for i := 1 step 1 until 10 do
  begin
    n := i;
    for j := 1 step 1 until 10 do
      colUsed[j] := false;
    for j := 1 step 1 until 20 do
      begin
        diag1Used[j] := false;
        diag2Used[j] := false
      end;
    ans := countQueens(1);
    outinteger(1, i);
    outinteger(1, ans);
    outstring(1, "\n")
  end;
  stop
end.
