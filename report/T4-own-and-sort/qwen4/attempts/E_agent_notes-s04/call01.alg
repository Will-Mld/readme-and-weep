integer procedure random(restart); Boolean restart;
begin
  own integer state;
  if restart then
    begin state := 1; random := 1 end
  else
    begin
      state := 25173 * state + 13849 - entier((25173 * state + 13849) / 65536) * 65536;
      random := state
    end
end random;

procedure sortarr(a, n, before);
  value n; integer array a; integer n; Boolean procedure before;
begin
  integer i, j, t;
  for i := 1 step 1 until n - 1 do
    for j := i + 1 step 1 until n do
      if before(a[j], a[i]) then
        begin t := a[i]; a[i] := a[j]; a[j] := t end
end sortarr;

Boolean procedure less(x, y); value x, y; integer x, y;
  less := x < y;

Boolean procedure modless(x, y); value x, y; integer x, y;
begin
  integer mx, my;
  mx := x - entier(x / 100) * 100;
  my := y - entier(y / 100) * 100;
  modless := mx < my | mx = my & x > y
end modless;

begin
  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sortarr(a, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sortarr(a, 20, modless);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end.
