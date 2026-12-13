begin
  integer array A[1:20];
  integer i, j, t, r;
  Boolean procedure less(x, y); integer x, y; less := x < y;
  Boolean procedure modBefore(x, y); integer x, y; modBefore := ((x - 100 * entier(x / 100)) < (y - 100 * entier(y / 100))) | (((x - 100 * entier(x / 100)) = (y - 100 * entier(y / 100))) & (x > y));
  integer procedure random(restart); Boolean restart; own integer state; begin if restart then state := 1 else state := (25173 * state + 13849) - 65536 * entier((25173 * state + 13849) / 65536); random := state end
  r := random(true);
  for i := 1 step 1 until 20 do A[i] := random(false);
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if less(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if modBefore(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
end
