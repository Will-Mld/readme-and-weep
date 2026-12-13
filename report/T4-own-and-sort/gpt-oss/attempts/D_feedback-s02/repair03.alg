integer procedure random(restart);
  Boolean restart;
  own integer state;
  begin
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
    random := state
  end;

Boolean procedure less(x, y);
  integer x, y;
  Boolean less;
  begin
    less := x < y
  end;

Boolean procedure modcompare(x, y);
  integer x, y;
  Boolean modcompare;
  integer rx, ry;
  begin
    rx := x - 100 * (x % 100);
    ry := y - 100 * (y % 100);
    if rx < ry then
      modcompare := true
    else if rx = ry then
      modcompare := x > y
    else
      modcompare := false
  end;

procedure sort(a, n, before);
  integer n;
  integer array a[1:n];
  procedure before(x, y);
    integer x, y;
    Boolean before;
  end;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      begin
        for j := i+1 step 1 until n do
          if before(a[j], a[i]) then
            begin
              temp := a[i];
              a[i] := a[j];
              a[j] := temp
            end
      end
  end;

integer i;
integer array a[1:20];
begin
  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, modcompare);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  stop
end.
