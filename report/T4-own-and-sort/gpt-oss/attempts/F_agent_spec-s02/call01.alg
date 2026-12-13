begin
  procedure random(restart);
    Boolean procedure random;
    Boolean restart;
    integer state;
  begin
    if restart then
      state := 1;
    else
      state := (25173 * state + 13849) mod 65536;
    random := state;
  end.
  array a[20];
  integer i, n;
  integer temp;
  procedure lt(x, y); Boolean procedure lt; integer x, y;
  begin
    lt := x < y;
  end.
  procedure cmp(x, y); Boolean procedure cmp; integer x, y;
  begin
    cmp := ((x - (x ÷ 100) * 100) < (y - (y ÷ 100) * 100) |
            ((x - (x ÷ 100) * 100) = (y - (y ÷ 100) * 100) & (x > y));
  end.
  procedure sort(a, n, before);
    array a;
    integer n;
    Boolean procedure before;
    integer i, j, minIndex, temp;
  begin
    for i := 1 step 1 until n-1 do
      begin
        minIndex := i;
        for j := i+1 step 1 until n do
          if before(a[j], a[minIndex]) then
            minIndex := j;
        if i != minIndex then
          begin
            temp := a[i];
            a[i] := a[minIndex];
            a[minIndex] := temp;
          end;
      end;
  end.
  begin
    n := 20;
    random(true);
    for i := 1 step 1 until n do
      a[i] := random(false);
    sort(a, n, lt);
    for i := 1 step 1 until n do
      begin
        outinteger(1, a[i]);
        outstring(1, "\n");
      end;
    sort(a, n, cmp);
    for i := 1 step 1 until n do
      begin
        outinteger(1, a[i]);
        outstring(1, "\n");
      end;
  end.
end.
