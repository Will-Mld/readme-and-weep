begin
  integer array A[1:20];
  integer k;
  Boolean procedure less (x, y); value x, y; integer x, y; begin less := x < y; end;
  Boolean procedure customLess (x, y); value x, y; integer x, y; begin integer xmod, ymod; xmod := x - 100 * (x % 100); ymod := y - 100 * (y % 100); customLess := (xmod < ymod) | ((xmod = ymod) & (x > y)); end;
  integer procedure random (restart); value restart; Boolean restart; begin own integer state; if restart then state := 1 else state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536); random := state; end;
  procedure sort (a, n, before); array a; integer n; procedure before; begin integer i, j, t; for i := 1 step 1 until n - 1 do for j := i + 1 step 1 until n do if before(a[j], a[i]) then begin t := a[i]; a[i] := a[j]; a[j] := t end end; end;
  random(true);
  for k := 1 step 1 until 20 do A[k] := random(false);
  sort(A, 20, less);
  for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end;
  sort(A, 20, customLess);
  for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end
end
