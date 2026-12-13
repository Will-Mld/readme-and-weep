begin
  comment Random number generator with internal state;
  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin state := (25173 * state + 13849) mod 65536; random := state end
    end random;

  comment Comparison: x must come before y;
  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  comment Comparison: x mod 100 before y mod 100, ties broken by larger x first;
  Boolean procedure modless(x, y);
    value x, y; integer x, y;
    modless := (x mod 100 < y mod 100)
               | ((x mod 100 = y mod 100) & (x > y));

  comment In-place insertion sort of a[1..n] according to before;
  procedure sort(n, a, before);
    value n; integer n; integer array a; Boolean procedure before;
    begin
      integer i, j, v;
      for i := 2 step 1 until n do
        begin
          v := a[i];
          j := i - 1;
          while j >= 1 & before(a[j], v) do
            begin a[j + 1] := a[j]; j := j - 1 end;
          a[j + 1] := v
        end
    end sort;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(20, a, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(20, a, modless);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
