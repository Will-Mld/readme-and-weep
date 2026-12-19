begin
integer i, j, n, ires;
real res;
integer array a[1:3, 1:4], b[1:4, 1:3];
real procedure Sum (ix, lo, hi, t); value lo, hi; integer ix, lo, hi; real t;
begin real acc;
  acc := 0;
  for ix := lo step 1 until hi do acc := acc + t;
  Sum := acc
end;
for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do a[i, j] := i + j;
for j := 1 step 1 until 4 do for i := 1 step 1 until 3 do b[j, i] := j - i;
ires := Sum(i, 1, 10, i * i);
outinteger(1, ires);
outstring(1, "\n");
res := Sum(n, 1, 100, 1 / n);
outreal(1, res);
outstring(1, "\n");
ires := Sum(j, 1, 4, Sum(i, 1, 3, a[i, j] * b[j, i]));
outinteger(1, ires);
outstring(1, "\n");
res := Sum(n, 1, 50, 1 / (n * (n + 1)));
outreal(1, res);
outstring(1, "\n")
end
