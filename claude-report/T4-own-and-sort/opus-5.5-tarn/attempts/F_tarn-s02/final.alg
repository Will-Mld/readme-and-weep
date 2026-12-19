begin
  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    if restart then state := 1
    else begin
      state := 25173 * state + 13849;
      state := state - (state % 65536) * 65536
    end;
    random := state
  end;

  integer procedure mod(x, m); value x, m; integer x, m;
    mod := x - (x % m) * m;

  procedure sort(a, n, before); value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, v;
    for i := 2 step 1 until n do
    begin
      v := a[i];
      j := i - 1;
      loop:
      if j >= 1 then
      begin
        if before(v, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto loop
        end
      end;
      a[j + 1] := v
    end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); value x, y; integer x, y;
    lessmod := mod(x, 100) < mod(y, 100) |
               (mod(x, 100) = mod(y, 100) & x > y);

  procedure print(a, n); value n; integer array a; integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end;

  integer array a[1:20];
  integer i, first;

  first := random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  print(a, 20);
  sort(a, 20, lessmod);
  print(a, 20)
end
