begin
  integer array a[1:20];

  procedure random (restart); value random; integer random; Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
    random := state
  end;

  procedure before1 (x, y); value before1; Boolean before1; integer x, y;
  begin
    before1 := x < y
  end;

  procedure before2 (x, y); value before2; Boolean before2; integer x, y;
  begin
    integer xm, ym;
    xm := x - 100 * (x % 100);
    ym := y - 100 * (y % 100);
    if xm < ym then
      before2 := true
    else
      if xm > ym then
        before2 := false
      else
        before2 := x > y
  end;

  procedure sort (a, n, before); value sort; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, temp;
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          begin
            temp := a[j];
            a[j] := a[j+1];
            a[j+1] := temp
          end
  end;

  integer i;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, before1);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, before2);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
end
