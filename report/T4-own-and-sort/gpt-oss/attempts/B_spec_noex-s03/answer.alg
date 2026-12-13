begin
  integer procedure random(restart);
    value restart;
    Boolean restart;
    own integer state;
  begin
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := 25173 * state + 13849;
        state := state - 65536 * (state ÷ 65536);
        random := state
      end
  end

  Boolean procedure less(x, y);
    value x, y; Integer x, y;
  begin
    less := x < y
  end

  Boolean procedure modsort(x, y);
    value x, y; Integer x, y;
    integer rx, ry;
  begin
    rx := x - 100 * (x ÷ 100);
    ry := y - 100 * (y ÷ 100);
    if rx < ry then
      modsort := true
    else if rx > ry then
      modsort := false
    else
      modsort := x > y
  end

  procedure sort(a, n, before);
    integer array a; Integer n; Boolean procedure before;
    integer i, j, t;
  begin
    for i := 1 step 1 until n-1 do
      for j := i+1 step 1 until n do
        if before(a[j], a[i]) then
          begin
            t := a[i];
            a[i] := a[j];
            a[j] := t
          end
  end

  integer array a[1:20];
  integer n, i;

  n := 20;
  call random(true);
  for i := 1 step 1 until n do
    a[i] := random(false);
  call sort(a, n, less);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  call sort(a, n, modsort);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  stop
end
