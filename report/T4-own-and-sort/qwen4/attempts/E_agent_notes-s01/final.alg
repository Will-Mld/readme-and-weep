begin
  comment Modular reduction for non-negative integers (the % operator is
  unreliable in this implementation, so we compute it with real division);
  integer procedure irem(x, m);
    value x, m; integer x, m;
    irem := x - m * entier(x / m);

  comment Random integer generator; its state is internal to the procedure
  and therefore survives between calls;
  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := irem(25173 * state + 13849, 65536);
      random := state
    end random;

  comment Ordering: x must come before y iff x is less than y;
  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  comment Ordering: x mod 100 before y mod 100; equal residues are ordered
  by decreasing x;
  Boolean procedure modless(x, y);
    value x, y; integer x, y;
    begin
      integer rx, ry;
      rx := irem(x, 100);
      ry := irem(y, 100);
      if rx < ry then
        modless := true
      else
      if rx > ry then
        modless := false
      else
        modless := x > y
    end modless;

  comment In-place insertion sort of a[1..n] according to before;
  procedure sort(n, a, before);
    value n; integer n; integer array a; Boolean procedure before;
    begin
      integer i, j, v;
      for i := 2 step 1 until n do
        begin
          v := a[i];
          j := i - 1;
        shift: if j >= 1 & before(a[j], v) then
          begin a[j + 1] := a[j]; j := j - 1; go to shift end;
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
