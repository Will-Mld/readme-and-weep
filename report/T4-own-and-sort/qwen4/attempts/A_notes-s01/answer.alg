begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer prod;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        prod := state * 25173 + 13849;
        state := prod - (prod / 65536) * 65536;
        random := state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
    integer px, py;
  begin
    px := x - (x / 100) * 100;
    py := y - (y / 100) * 100;
    lessmod := (px < py) | ((px = py) & (x > y))
  end lessmod;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j + 1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j + 1];
            arr[j + 1] := t
          end
  end sort;

  i := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end.
