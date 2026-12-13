begin
  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) % 65536;
      random := state
    end random;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y; integer x, y;
    begin
      integer rx, ry;
      rx := x - 100 * entier(x % 100);
      ry := y - 100 * entier(y % 100);
      modless := rx < ry;
      if rx = ry then modless := x > y
    end modless;

  procedure sort(n, a, before);
    value n; integer n; integer array a; Boolean procedure before;
    begin
      integer i, j, v;
label nexti, shift, after;
      for i := 2 step 1 until n do
        begin
          v := a[i];
          j := i - 1;
        shift: if j >= 1 & before(a[j], v) then
          begin a[j + 1] := a[j]; j := j - 1; go to shift end;
        after: a[j + 1] := v;
        nexti: ;
        end
    end sort;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(20, a, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(20, a, modless);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
