begin
  integer array v[1:20];
  integer k;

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

  integer procedure rem(x, m);
    value x, m;
    integer x, m;
  begin
    rem := x - (x % m) * m
  end rem;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := rem(x, 100);
    q := rem(y, 100);
    modless := p < q | (p = q & x > y)
  end modless;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, key, w;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
    shift:
      if j >= 1 then
      begin
        w := a[j];
        if before(key, w) then
        begin
          a[j + 1] := w;
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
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

  k := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
end
