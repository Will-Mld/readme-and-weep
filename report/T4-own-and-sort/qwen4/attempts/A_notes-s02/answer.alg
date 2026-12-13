begin
  integer array a[1:20];
  integer i;

  integer procedure imod(x, m);
    value x, m;
    integer x, m;
    begin
      real rx;
      real rm;
      rx := x;
      rm := m;
      imod := x - m * entier(rx / rm)
    end;

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer s;
      if restart then
        s := 1
      else
        s := imod(25173 * s + 13849, 65536);
      random := s
    end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      integer rx;
      integer ry;
      rx := imod(x, 100);
      ry := imod(y, 100);
      modless := (rx < ry) | ((rx = ry) & (x > y))
    end;

  procedure sortit(n, arr, before);
    value n;
    integer n;
    integer array arr;
    Boolean procedure before;
    begin
      integer p;
      integer q;
      integer t;
      for p := 1 step 1 until n - 1 do
        for q := n step -1 until p + 1 do
          if before(arr[q], arr[q-1]) then
            begin
              t := arr[q];
              arr[q] := arr[q-1];
              arr[q-1] := t
            end
    end;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sortit(20, a, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sortit(20, a, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
