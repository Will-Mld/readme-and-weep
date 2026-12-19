begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure mod(x, m); value x, m; integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    if restart then state := 1
    else state := mod(25173 * state + 13849, 65536);
    random := state
  end;

  procedure sort(b, n, before); value n;
    integer array b; integer n; Boolean procedure before;
  begin
    integer p, j, v;
    for p := 2 step 1 until n do
    begin
      v := b[p];
      j := p - 1;
      loop:
      if j >= 1 then
      begin
        if before(v, b[j]) then
        begin
          b[j+1] := b[j];
          j := j - 1;
          goto loop
        end
      end;
      b[j+1] := v
    end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); value x, y; integer x, y;
  begin
    integer mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lessmod := (mx < my) | ((mx = my) & (x > y))
  end;

  procedure print(b, n); value n;
    integer array b; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, b[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  print(a, 20);
  sort(a, 20, lessmod);
  print(a, 20)
end
