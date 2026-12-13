begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := ((x - (x % 100) * 100) < (y - (y % 100) * 100))
             | (((x - (x % 100) * 100) = (y - (y % 100) * 100)) & (x > y));

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            begin
              if before(arr[k], arr[q]) then q := k
            end;
          t := arr[p]; arr[p] := arr[q]; arr[q] := t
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
    end;

  stop
end
