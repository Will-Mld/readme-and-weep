begin
integer procedure random(restart);
value restart; Boolean restart;
begin
  own integer state;
  if restart then
    begin state := 1; random := 1 end
  else
    begin integer t; t := 25173 * state + 13849; state := t - entier(t / 65536) * 65536; random := state end
end random;

Boolean procedure less(x, y);
value x, y; integer x, y;
  less := x < y;

integer procedure mod100(x); value x; integer x;
  mod100 := x - entier(x / 100) * 100;

Boolean procedure lessmod(x, y);
value x, y; integer x, y;
  lessmod := (mod100(x) < mod100(y)) | (mod100(x) = mod100(y) & x > y);

procedure sortarr(n, a, before);
value n; integer n; integer array a; Boolean procedure before;
begin
  integer i, j, minj, t;
  for i := 1 step 1 until n - 1 do
    begin
      minj := i;
      for j := i + 1 step 1 until n do
        if before(a[j], a[minj]) then minj := j;
      if minj != i then
        begin t := a[i]; a[i] := a[minj]; a[minj] := t end
    end
end sortarr;

begin
  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sortarr(20, a, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sortarr(20, a, lessmod);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end
end
