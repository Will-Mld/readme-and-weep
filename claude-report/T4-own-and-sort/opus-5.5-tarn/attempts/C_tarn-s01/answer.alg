begin
  integer i, dummy;
  integer array v[1:20];

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then state := 1
    else begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before); value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer p, q, w;
    for p := 1 step 1 until n - 1 do
      for q := p + 1 step 1 until n do
        if before(a[q], a[p]) then
        begin
          w := a[p];
          a[p] := a[q];
          a[q] := w
        end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y); value x, y; integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  end;

  procedure print(a, n); value n;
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
  sort(v, 20, lastdigits);
  print(v, 20)
end
