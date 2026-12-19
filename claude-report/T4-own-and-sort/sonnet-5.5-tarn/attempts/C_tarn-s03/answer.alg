begin
  integer array data[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer p, j, v;
    for p := 2 step 1 until n do
    begin
      v := a[p];
      j := p - 1;
    again:
      if j >= 1 then
      begin
        if before(v, a[j]) then
        begin
          a[j+1] := a[j];
          j := j - 1;
          goto again
        end
      end;
      a[j+1] := v
    end
  end;

  Boolean procedure ascending(x, y);
    value x, y;
    integer x, y;
  ascending := x < y;

  Boolean procedure bylastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    bylastdigits := mx < my | mx = my & x > y
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    data[i] := random(false);

  sort(data, 20, ascending);
  print(data, 20);

  sort(data, 20, bylastdigits);
  print(data, 20)
end
