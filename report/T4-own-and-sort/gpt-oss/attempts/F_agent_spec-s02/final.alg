begin
  procedure random(restart);
    value random;
    Boolean restart;
    own integer state;
    integer random;
  begin
    if restart then state := 1 else state := (25173 * state + 13849) % 65536;
    random := state;
  end;
  procedure lt(x, y);
    value lt;
    integer x, y;
    Boolean lt;
  begin
    lt := x < y;
  end;
  procedure cmp(x, y);
    value cmp;
    integer x, y;
    Boolean cmp;
  begin
    cmp := ((x % 100) < (y % 100)) | (((x % 100) = (y % 100)) & (x > y));
  end;
  procedure sort(a, n, before);
    array a;
    integer n;
    procedure before;
    integer i, j, minIndex, temp;
  begin
    for i := 1 step 1 until n-1 do
      begin
        minIndex := i;
        for j := i+1 step 1 until n do
          if before(a[j], a[minIndex]) then minIndex := j;
        if i != minIndex then
          begin
            temp := a[i];
            a[i] := a[minIndex];
            a[minIndex] := temp;
          end;
      end;
  end;
  integer n;
  integer i;
  integer array a[1:20];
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
