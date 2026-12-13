begin
  integer array a[1:20];
  integer i;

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
          state := (25173 * state + 13849) - (entier((25173 * state + 13849) / 65536)) * 65536;
          random := state
        end
    end;

  integer procedure imd(x, m);
    value x, m; integer x, m;
    imd := x - entier(x / m) * m;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y; integer x, y;
    modless := (imd(x, 100) < imd(y, 100)) or
               ((imd(x, 100) = imd(y, 100)) and (x > y));

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n;
    Boolean procedure before;
    begin
      integer t, i2, j2;
      for i2 := 1 step 1 until n - 1 do
        for j2 := 1 step 1 until n - i2 do
          if before(arr[j2 + 1], arr[j2]) then
            begin
              t := arr[j2];
              arr[j2] := arr[j2 + 1];
              arr[j2 + 1] := t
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

  sort(a, 20, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
end
