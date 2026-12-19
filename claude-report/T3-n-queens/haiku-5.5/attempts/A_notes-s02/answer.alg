begin
  comment N-queens: count placements for board sizes 1 to 10;
  integer n, cnt, i;
  integer array col[1:10];
  integer array d1[2:20];
  integer array d2[1:19];

  procedure place(r);
  value r;
  integer r;
  begin
    integer c;
    if r > n then
      cnt := cnt + 1
    else
      for c := 1 step 1 until n do
        if col[c] = 0 and d1[r + c] = 0 and d2[r - c + 10] = 0 then
        begin
          col[c] := 1;
          d1[r + c] := 1;
          d2[r - c + 10] := 1;
          place(r + 1);
          col[c] := 0;
          d1[r + c] := 0;
          d2[r - c + 10] := 0
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for i := 1 step 1 until 10 do col[i] := 0;
    for i := 2 step 1 until 20 do d1[i] := 0;
    for i := 1 step 1 until 19 do d2[i] := 0;
    cnt := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
  end
end
