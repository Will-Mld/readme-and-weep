begin

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
    begin
      state := 25173 * state + 13849;
      state := state - (state % 65536) * 65536
    end;
    random := state
  end random;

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
      shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          go to shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    lessmod := p < q | (p = q & x > y)
  end lessmod;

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

  integer array v[1:20];
  integer k, first;

  first := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lessmod);
  print(v, 20)

end
