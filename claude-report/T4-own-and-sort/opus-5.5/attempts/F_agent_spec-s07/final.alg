begin
  integer array v[1:20];
  integer i;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    if restart then state := 1
    else begin
      integer t;
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end random;

  integer procedure mod(x, m);
    value x, m; integer x, m;
    mod := x - (x % m) * m;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod(x, 100); q := mod(y, 100);
    lastdigits := p < q | (p = q & x > y)
  end lastdigits;

  procedure sort(a, n, before);
    value n; integer n; integer array a;
    Boolean procedure before;
  begin
    integer i, j, key;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
    shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          go to shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n; integer n; integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  random(true);
  for i := 1 step 1 until 20 do v[i] := random(false);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lastdigits);
  print(v, 20)
end
