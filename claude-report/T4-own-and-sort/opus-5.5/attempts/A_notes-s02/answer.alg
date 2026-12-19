begin
  integer array a[1:20];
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

  integer procedure mod100(x);
    value x;
    integer x;
    mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    lessmod := (p < q) | ((p = q) & (x > y))
  end lessmod;

  procedure sort(a, n, before);
    value n;
    integer n;
    integer array a;
    Boolean procedure before;
  begin
    integer i, j, key;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
    loop:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto loop
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n;
    integer n;
    integer array a;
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
    a[i] := random(false);

  sort(a, 20, less);
  print(a, 20);

  sort(a, 20, lessmod);
  print(a, 20)
end
