begin
  integer procedure random(restart);
    value restart;
    boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      t := 25173 * state + 13849;
      state := t - 65536 * (t % 65536);
      random := state
    end
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    boolean procedure before;
  begin
    integer i, j, t;
    boolean done;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i - 1;
      done := false;
      while !done do
        if j < 1 then done := true
        else if before(t, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1
        end
        else done := true;
      a[j + 1] := t
    end
  end;

  boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := (x < y)
  end;

  boolean procedure byLast2(x, y);
    value x, y;
    integer x, y;
  begin
    integer rx, ry;
    rx := x - 100 * (x % 100);
    ry := y - 100 * (y % 100);
    byLast2 := (rx < ry) | ((rx = ry) & (x > y))
  end;

  integer array v[1:20];
  integer i, k;

  k := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end;

  sort(v, 20, byLast2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end
end
