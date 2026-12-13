begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 **end** else** begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **end**;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v, k;
  for i := 2 step 1 until n do begin
    v := a[i];
    j := i - 1;
    k := 0;
    for k := 0, 0 while (j >= 1) & before(v, a[j]) do begin a[j+1] := a[j]; j := j - 1 **end**;
    a[j+1] := v
  end
end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") **end**;
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") **end**;
end
