begin
  integer n, count, i;
  Boolean array col[1:10], d1[2:20], d2[-9:9];

  procedure place(r);
    value r;
    integer r;
  begin
    integer c;
    if r > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !d1[r + c] & !d2[r - c] then
        begin
          col[c] := true;
          d1[r + c] := true;
          d2[r - c] := true;
          place(r + 1);
          col[c] := false;
          d1[r + c] := false;
          d2[r - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    d1[i] := false;
  for i := -9 step 1 until 9 do
    d2[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
