begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin own integer state;
      if restart then state := 1
      else
        begin integer t;
          t := 25173 * state + 13849;
          state := t - 65536 * entier(t / 65536)
        end;
      random := if restart then 1 else state
    end;

  boolean procedure less(x, y); integer x, y;
    less := x < y;

  boolean procedure modless(x, y); integer x, y;
    begin integer rx, ry;
      rx := x - 100 * entier(x / 100);
      ry := y - 100 * entier(y / 100);
      modless := rx < ry | (rx = ry) & (x > y)
    end;

  procedure sort(arr, n, before);
    integer array arr; integer n; boolean procedure before;
    begin integer i, j, t;
      for i := 1 step 1 until n do
        for j := i+1 step 1 until n do
          if before(arr[j], arr[i]) then
            begin t := arr[i]; arr[i] := arr[j]; arr[j] := t end
    end sort;

  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);

  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, modless);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
end
