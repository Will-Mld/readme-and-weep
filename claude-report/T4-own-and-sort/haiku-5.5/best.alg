begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536;
        random := state
      end
  end;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j+1];
            arr[j+1] := t
          end
  end;

  Boolean procedure before1(x, y);
    value x, y;
    integer x, y;
  begin
    before1 := x < y
  end;

  Boolean procedure before2(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    if mx < my then
      before2 := true
    else if mx = my then
      before2 := x > y
    else
      before2 := false
  end;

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
    end
end
