begin
  integer n, count;
  Boolean array row[1:10], up[2:20], down[-9:9];

  procedure place(c);
    value c;
    integer c;
  begin
    integer r;
    if c > n then
      count := count + 1
    else
      for r := 1 step 1 until n do
        if !row[r] & !up[r + c] & !down[r - c] then
        begin
          row[r] := true;
          up[r + c] := true;
          down[r - c] := true;
          place(c + 1);
          row[r] := false;
          up[r + c] := false;
          down[r - c] := false
        end
  end place;

  integer procedure queens(size);
    value size;
    integer size;
  begin
    integer i;
    n := size;
    count := 0;
    for i := 1 step 1 until 10 do row[i] := false;
    for i := 2 step 1 until 20 do up[i] := false;
    for i := -9 step 1 until 9 do down[i] := false;
    place(1);
    queens := count
  end queens;

  integer k, result;

  for k := 1 step 1 until 10 do
  begin
    result := queens(k);
    outinteger(1, k);
    outinteger(1, result);
    outstring(1, "\n")
  end
end
