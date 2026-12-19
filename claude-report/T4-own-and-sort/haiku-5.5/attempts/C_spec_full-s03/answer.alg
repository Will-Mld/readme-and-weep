begin
integer procedure random(restart); value restart; Boolean restart;
begin
  own integer state;
  integer t;
  if restart then
  begin state := 1; random := 1 end
  else
  begin
    t := 25173 * state + 13849;
    state := t - 65536 * (t % 65536);
    random := state
  end
end;

Boolean procedure byvalue(x, y); value x, y; integer x, y;
  byvalue := x < y;

Boolean procedure bymod(x, y); value x, y; integer x, y;
  bymod := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));

procedure sort(a, n, before); value n;
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, t;
  for i := 2 step 1 until n do
  begin
    t := a[i];
    j := i;
  Shift:
    if (if j > 1 then before(t, a[j - 1]) else false) then
    begin
      a[j] := a[j - 1];
      j := j - 1;
      goto Shift
    end;
    a[j] := t
  end
end;

integer array a[1:20];
integer i, k;

k := random(true);
for i := 1 step 1 until 20 do a[i] := random(false);

sort(a, 20, byvalue);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end;

sort(a, 20, bymod);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end
end
