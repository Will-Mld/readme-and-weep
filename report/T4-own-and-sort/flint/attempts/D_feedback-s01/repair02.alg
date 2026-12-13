begin
  integer array a[1:20];
  integer i;
  integer procedure random(restart); value restart; Boolean restart; begin own integer state; integer temp; if restart then state := 1; else begin temp := (25173 * state + 13849); state := temp - 65536 * entier(temp / 65536); end; random := state; end
  procedure lessThan(x, y); value x, y; integer x; integer y; lessThan := x < y;
  procedure modLess(x, y); value x, y; integer x; integer y; begin integer r, s; r := x - 100 * entier(x / 100); s := y - 100 * entier(y / 100); modLess := (r < s) | (r = s & x > y); end
  procedure sort(A, n, before); array A; integer n; procedure before; begin integer i, j, temp; for i := 1 step 1 until n - 1 do for j := 1 step 1 until n - i do if before(A[j+1], A[j]) then begin temp := A[j]; A[j] := A[j+1]; A[j+1] := temp; end; end; end
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, lessThan);
  for i := 1 step 1 until 20 do outinteger(1, a[i]); outstring(1, "\n");
  sort(a, 20, modLess);
  for i := 1 step 1 until 20 do outinteger(1, a[i]); outstring(1, "\n");
end
