begin
  integer function random;
  boolean restart;
  begin
    own integer state;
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

  boolean function less;
  integer x, y;
  begin
    less := x < y
  end;

  boolean function less_mod;
  integer x, y, x100, y100;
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

  procedure sort;
  integer array a[1:20];
  boolean procedure before;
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

  integer array a[1:20];
  integer i;

  random(true);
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
