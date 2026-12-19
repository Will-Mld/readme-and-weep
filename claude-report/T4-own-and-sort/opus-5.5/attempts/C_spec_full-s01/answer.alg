begin
  integer array v[1:20];
  integer i, first;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer k, j, key;
    for k := 2 step 1 until n do
    begin
      key := a[k];
      j := k - 1;
      shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  first := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lastdigits);
  print(v, 20)
end
