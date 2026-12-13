begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) |
               (((x % 100) = (y % 100)) & (x > y));

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end;

  procedure sort(arr, n, order);
    integer array arr;
    integer n;
    Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
          end
  end;

  random(true);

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
end
