begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure mod(x, m);
    value x, m; integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    if restart then state := 1
    else state := mod(25173 * state + 13849, 65536);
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

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := p < q | (p = q & x > y)
  end lastdigits;

  procedure print;
  begin
    integer i;
    for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  print;
  sort(a, 20, lastdigits);
  print
end
