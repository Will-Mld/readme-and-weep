begin
  integer array a[1:20];

  integer procedure random(restart);
  value restart; Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin state := (25173 * state + 13849) mod 65536; random := state end
  end random;

  procedure sort(n, arr, before);
  value n; integer n; integer array arr; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin t := arr[j]; arr[j] := arr[j+1]; arr[j+1] := t end
  end sort;

  Boolean procedure less(x, y);
  value x, y; integer x, y;
  less := x < y;

  Boolean procedure modcomp(x, y);
  value x, y; integer x, y;
  modcomp := (x mod 100) < (y mod 100)
             or ((x mod 100) = (y mod 100) and x > y);

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(20, a, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(20, a, modcomp);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
end.
