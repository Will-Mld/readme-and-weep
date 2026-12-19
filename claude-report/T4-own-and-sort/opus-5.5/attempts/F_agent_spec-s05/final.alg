begin
  integer array a[1:20];
  integer i, first;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then state := 1
    else begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end random;

  procedure sort(a, n, before);
    value n; integer array a; integer n;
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
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  integer procedure mod100(x);
    value x; integer x;
    mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
    lastdigits := mod100(x) < mod100(y) |
                  mod100(x) = mod100(y) & x > y;

  procedure print;
  begin
    integer k;
    for k := 1 step 1 until 20 do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end print;

  first := random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  print;
  sort(a, 20, lastdigits);
  print
end
