begin
  integer procedure random(restart);
  Boolean restart;
  begin
    own integer st;
    if restart then
      begin st := 1; random := 1 end
    else
      begin
        st := 25173 * st + 13849;
        st := st - (st % 65536) * 65536;
        random := st
      end
  end random;

  Boolean procedure less(x, y);
  integer x, y;
  less := x < y;

  Boolean procedure modless(x, y);
  integer x, y;
  begin
    integer rx, ry;
    rx := x - (x % 100) * 100;
    ry := y - (y % 100) * 100;
    modless := (rx < ry) | (rx = ry & x > y)
  end modless;

  procedure sort(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, m, w;
    for i := 1 step 1 until n do
      begin
        m := i;
        for j := i+1 step 1 until n do
          if before(a[j], a[m]) then m := j;
        if m != i then
          begin w := a[i]; a[i] := a[m]; a[m] := w end
      end
  end sort;

  integer array A[1:20];
  integer k;

  k := random(true);
  for k := 1 step 1 until 20 do A[k] := random(false);
  sort(A, 20, less);
  for k := 1 step 1 until 20 do
    begin outinteger(1, A[k]); outstring(1, "\n") end;
  sort(A, 20, modless);
  for k := 1 step 1 until 20 do
    begin outinteger(1, A[k]); outstring(1, "\n") end
end
