begin
  Boolean procedure byLess(x, y); integer x; integer y; byLess := x < y;
  Boolean procedure byMod(x, y); integer x; integer y; byMod := (x - (x ÷ 100) * 100 < y - (y ÷ 100) * 100) or ((x - (x ÷ 100) * 100 = y - (y ÷ 100) * 100) and (x > y));
  integer procedure random(restart); Boolean restart; begin own integer state; if restart then state := 1 else state := (25173 * state + 13849) - ((25173 * state + 13849) ÷ 65536) * 65536; random := state; end;
  procedure sort(a, n, cmp); array a; integer n; procedure cmp; integer i, j, k; begin for i := 1 to n - 1 do for j := 1 to n - i do if cmp(a[j+1], a[j]) then begin k := a[j]; a[j] := a[j+1]; a[j+1] := k; end; end;
  integer n, i, dummy; integer array a[1:20]; n := 20; dummy := random(true); for i := 1 to n do a[i] := random(false);
  sort(a, n, byLess);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
  sort(a, n, byMod);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
end
