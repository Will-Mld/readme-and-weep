begin
  integer procedure random(restart);
    value restart; boolean restart;
    begin
      own integer st;
      if restart then
        begin st := 1; random := 1 end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536);
          random := st
        end
    end random;

  procedure sortit(a, n, before);
    value n; integer n; integer array a; boolean procedure before;
    begin
      integer i, j, t;
      for i := 2 step 1 until n do
        for j := i step -1 until 2 do
          if before(a[j], a[j-1]) then
            begin t := a[j]; a[j] := a[j-1]; a[j-1] := t end
    end sortit;

  boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  boolean procedure modless(x, y);
    value x, y; integer x, y;
    begin
      integer mx, my;
      mx := x - 100 * entier(x / 100);
      my := y - 100 * entier(y / 100);
      modless := mx < my \/ (mx = my /\ x > y)
    end modless;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sortit(a, 20, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sortit(a, 20, modless);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end.
