begin
  /* function random with persistent state */
  procedure random(restart);
  value restart;
  boolean restart;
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
        state := state - 65536 * (state / 65536);
        random := state
      end
  end;

  /* comparison: x < y */
  procedure less(x, y);
  value x, y;
  integer x, y;
  boolean less;
  begin
    less := x < y
  end;

  /* comparison: x mod 100 < y mod 100 or equal and x > y */
  procedure less_mod(x, y);
  value x, y;
  integer x, y;
  integer x100, y100;
  boolean less_mod;
  begin
    x100 := x - 100 * (x / 100);
    y100 := y - 100 * (y / 100);
    if x100 < y100 then
      less_mod := true
    else
      if x100 = y100 then
        less_mod := x > y
      else
        less_mod := false
  end;

  /* generic sorting procedure */
  procedure sort(a, before, n);
  array a[1:20];
  procedure before;
  integer n;
  begin
    integer i, j, temp;
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          begin
            temp := a[j];
            a[j] := a[j+1];
            a[j+1] := temp
          end
  end;

  /* main program */
  integer array a[1:20];
  integer i, dummy;

  dummy := random(true);          /* initialise random state */

  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, less, 20);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, less_mod, 20);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
