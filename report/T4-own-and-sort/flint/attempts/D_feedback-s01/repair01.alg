begin
  integer array a[1:20];
  integer i;
  procedure random(restart) ; Boolean restart; begin own integer state; if restart then state := 1; else state := (25173 * state + 13849) - ((25173 * state + 13849) % 65536) * 65536; random := state; end
  procedure lessThan(x, y) ; value x, y; integer x; integer y; lessThan := x < y;
  procedure modLess(x, y) ; value x, y; integer x; integer y; begin integer r, s; r := x - (x % 100) * 100; s := y - (y % 100) * 100; modLess := (r < s) | (r = s & x > y); end
  procedure sort(A, n, before) ; array A; integer n; procedure before; begin integer i, min, j, temp; for i := 1 step 1 until n - 1 do min := i; for j := i + 1 step 1 until n do if ! before(A[min], A[j]) then min := j; if min != i then temp := A[i]; A[i] := A[min]; A[min] := temp; end
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, lessThan);
  for i := 1 step 1 until 20 do outinteger(1, a[i]); outstring(1, "\n");
  sort(a, 20, modLess);
  for i := 1 step 1 until 20 do outinteger(1, a[i]); outstring(1, "\n");
end
