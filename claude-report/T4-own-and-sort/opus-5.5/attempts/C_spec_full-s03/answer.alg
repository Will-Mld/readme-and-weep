begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := mod(25173 * state + 13849, 65536);
    random := state
  end random;

  procedure sort(a, n, before);
    value n;
    integer n;
    integer array a;
    Boolean procedure before;
  begin
    integer p, j, key;
    for p := 2 step 1 until n do
    begin
      key := a[p];
      j := p - 1;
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
  end sort;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lastdigits := mx < my | (mx = my & x > y)
  end lastdigits;

  procedure print(a, n);
    value n;
    integer n;
    integer array a;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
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
