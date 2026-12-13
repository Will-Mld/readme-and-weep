begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        state := 25173 * state + 13849;
        state := state - 65536 * (state / 65536);
        random := state
      end
  end;

  procedure sortit(n, a, order); value n; integer n; integer array a; Boolean procedure order;
  begin
    integer t, i, j;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if order(a[j], a[j+1]) = false then
          begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure modcmp(x, y); value x, y; integer x, y;
  begin
    modcmp := false;
    if (x - 100 * (x / 100)) < (y - 100 * (y / 100)) then modcmp := true
    else if (x - 100 * (x / 100)) = (y - 100 * (y / 100)) then modcmp := x > y
  end;

  begin
    integer array arr[1:20];
    integer i, dummy;
    dummy := random(true);
    for i := 1 step 1 until 20 do arr[i] := random(false);
    sortit(20, arr, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end;
    sortit(20, arr, modcmp);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end
  end
end
