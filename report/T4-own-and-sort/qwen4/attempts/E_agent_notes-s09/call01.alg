begin
  integer array b[1:20];
  integer dummy, i;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y; integer x, y;
    begin
      integer mx, my;
      mx := x - 100 * entier(x / 100);
      my := y - 100 * entier(y / 100);
      modless := mx < my | (mx = my & x > y)
    end modless;

  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin
          integer t;
          t := 25173 * state + 13849;
          state := t - 65536 * entier(t / 65536);
          random := state
        end
    end random;

  procedure sortarr(a, n, order);
    value n; integer array a; integer n; Boolean procedure order;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if !order(a[j], a[j+1]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end sortarr;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sortarr(b, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, b[i]); outstring(1, "\n") end;

  sortarr(b, 20, modless);
  for i := 1 step 1 until 20 do
    begin outinteger(1, b[i]); outstring(1, "\n") end;
end.
