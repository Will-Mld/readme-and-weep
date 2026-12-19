begin
  integer array v[1:20];
  integer i, dummy;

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
  end random;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
  begin
    mod := x - (x % m) * m
  end mod;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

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
  end sort;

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
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lastdigits);
  print(v, 20)
end
