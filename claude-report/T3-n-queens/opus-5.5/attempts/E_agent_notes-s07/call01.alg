begin
  integer n, count;
  Boolean array col[1:10], up[2:20], down[-9:9];
  integer i;

  procedure place(row);
    value row; integer row;
  begin
    integer c;
    if row > n then count := count + 1
    else
      for c := 1 step 1 until n do
        if col[c] & up[row + c] & down[row - c] then
        begin
          col[c] := up[row + c] := down[row - c] := false;
          place(row + 1);
          col[c] := up[row + c] := down[row - c] := true
        end
  end place;

  for i := 1 step 1 until 10 do col[i] := true;
  for i := 2 step 1 until 20 do up[i] := true;
  for i := -9 step 1 until 9 do down[i] := true;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
