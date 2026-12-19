begin
  integer n, k, count;
  Boolean array colf[1:10], d1[1:20], d2[1:20];

  procedure place(row, m);
    value row, m;
    integer row, m;
  begin
    integer c;
    if row > m then
      count := count + 1
    else
      for c := 1 step 1 until m do
        if !colf[c] & !d1[row + c] & !d2[row - c + 10] then
        begin
          colf[c] := true;
          d1[row + c] := true;
          d2[row - c + 10] := true;
          place(row + 1, m);
          colf[c] := false;
          d1[row + c] := false;
          d2[row - c + 10] := false
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for k := 1 step 1 until 10 do
      colf[k] := false;
    for k := 1 step 1 until 20 do
    begin
      d1[k] := false;
      d2[k] := false
    end;
    count := 0;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
