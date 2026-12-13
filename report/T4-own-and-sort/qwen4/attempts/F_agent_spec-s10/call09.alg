begin
  integer procedure random(restart);
    Boolean restart;
  begin
    own integer st;
    if restart then begin st := 1; random := 1 end
    else begin
      st := 25173 * st + 13849;
      st := st - 65536 * (st % 65536);
      random := st
    end
  end;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure modless(x, y); integer x, y;
  begin
    integer rx, ry;
    rx := x - 100 * (x % 100);
    ry := y - 100 * (y % 100);
    modless := (rx < ry) | ((rx = ry) & (x > y))
  end modless;

  procedure sort(a, n, before);
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, w;
    for i := 1 step 1 until n do
      for j := i step 1 until n do
        if before(a[j], a[i]) then
          begin w := a[i]; a[i] := a[j]; a[j] := w end
  end sort;

  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, modless);
  for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end
end
