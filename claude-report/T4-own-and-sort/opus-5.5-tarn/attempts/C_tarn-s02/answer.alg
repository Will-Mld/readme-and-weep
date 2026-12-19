begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer w;
    if restart then state := 1
    else begin
      w := 25173 * state + 13849;
      state := w - (w % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer p, q, t;
    for p := 2 step 1 until n do
    begin
      t := a[p];
      q := p - 1;
      shift:
      if q >= 1 then
      begin
        if before(t, a[q]) then
        begin
          a[q+1] := a[q];
          q := q - 1;
          goto shift
        end
      end;
      a[q+1] := t
    end
  end;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
  begin
    less := x < y
  end;

  Boolean procedure lessmod(x, y);
    value x, y; integer x, y;
  begin
    integer rx, ry;
    rx := x - (x % 100) * 100;
    ry := y - (y % 100) * 100;
    lessmod := (rx < ry) | ((rx = ry) & (x > y))
  end;

  procedure print(a, n);
    value n;
    integer array a; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do v[i] := random(false);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
end
