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
  end random;

  procedure sort(a, n, before);
    value n; integer n; integer array a;
    Boolean procedure before;
  begin
    integer i, j, x;
    for i := 2 step 1 until n do
    begin
      x := a[i];
      j := i - 1;
  loop:
      if j >= 1 then
      begin
        if before(x, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto loop
        end
      end;
      a[j + 1] := x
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

  integer array v[1:20];
  integer k;

  procedure print;
  begin
    integer i;
    for i := 1 step 1 until 20 do
    begin
      outinteger(1, v[i]);
      outstring(1, "\n")
    end
  end print;

  k := random(true);
  for k := 1 step 1 until 20 do v[k] := random(false);
  sort(v, 20, less);
  print;
  sort(v, 20, lastdigits);
  print
end
