begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    if restart then
      s := 1
    else
      s := 25173 * s + 13849;
    random := s - 65536 * entier(s / 65536)
  end random;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(a[j+1], a[j]) then
          begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
  end sort;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure mix(x, y); value x, y; integer x, y;
    begin
      integer mx, my;
      mx := x - 100 * entier(x / 100);
      my := y - 100 * entier(y / 100);
      mix := (mx < my) | ((mx = my) & (x > y))
    end mix;

  begin
    integer array arr[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      arr[i] := random(false);
    sort(arr, 20, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end;
    sort(arr, 20, mix);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end
  end
end.
