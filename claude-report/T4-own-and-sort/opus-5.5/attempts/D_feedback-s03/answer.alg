begin
  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(a[j], a[i]) then
        begin
          t := a[i];
          a[i] := a[j];
          a[j] := t
        end
  end;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    modless := p < q | (p = q & x > y)
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end;

  integer array v[1:20];
  integer k;

  k := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
end
