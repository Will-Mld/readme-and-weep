begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := 25173 * state + 13849 - 65536 * ((25173 * state + 13849) % 65536);
      random := state
    end;

  integer procedure m100(x); integer x;
    m100 := x - 100 * (x % 100);

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (m100(x) < m100(y))
             | ((m100(x) = m100(y)) & (x > y)) end;

  procedure sort(a, n, before);
    integer array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
