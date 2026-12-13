begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        integer k;
        state := 25173 * state + 13849;
        for k := 1 step 1 until 25174 do
          if state >= 65536 then state := state - 65536;
        random := state
      end
  end;

  procedure sortit(n, a, order); value n; integer n; integer array a; Boolean procedure order;
  begin
    integer t, i, j;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if !order(a[j], a[j+1]) then
          begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure modcmp(x, y); value x, y; integer x, y;
  begin
    integer mx, my, k;
    mx := x;
    for k := 1 step 1 until 25174 do if mx >= 100 then mx := mx - 100;
    my := y;
    for k := 1 step 1 until 25174 do if my >= 100 then my := my - 100;
    if mx < my then modcmp := true
    else modcmp := (mx = my) /\ (x > y)
  end;

  begin
    integer array arr[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do arr[i] := random(false);
    sortit(20, arr, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end;
    sortit(20, arr, modcmp);
    for i := 1 step 1 until 20 do
      begin outinteger(1, arr[i]); outstring(1, "\n") end
  end
end
