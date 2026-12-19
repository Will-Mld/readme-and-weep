begin
  integer array a[1:20];
  integer i, r;

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    integer v;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      v := 25173 * state + 13849;
      state := v - 65536 * (v % 65536);
      random := state
    end
  end;

  integer procedure md(x); value x; integer x;
    md := x - 100 * (x % 100);

  Boolean procedure lessp(x, y); value x, y; integer x, y;
    lessp := x < y;

  Boolean procedure cmp2(x, y); value x, y; integer x, y;
    cmp2 := md(x) < md(y) | md(x) = md(y) & x > y;

  procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i;
    shift:
      if j > 1 then
        if before(t, a[j-1]) then
        begin
          a[j] := a[j-1];
          j := j - 1;
          goto shift
        end;
      a[j] := t
    end
  end;

  r := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, lessp);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
    outstring(1, "\n")
  end;

  sort(a, 20, cmp2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
    outstring(1, "\n")
  end
end
