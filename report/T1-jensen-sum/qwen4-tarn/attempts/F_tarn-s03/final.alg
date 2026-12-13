begin integer i, j, res1, res3;
real res2, res4;
integer array a[1:3,1:4], b[1:4,1:3];
real procedure Sum(v, s, lo, hi);
    value lo, hi;
    integer v;
    real s;
    integer lo, hi;
    begin real total;
    total := 0;
    for v := lo step 1 until hi do total := total + (s);
    Sum := total
end Sum;
for i := 1 step 1 until 3 do begin for j := 1 step 1 until 4 do a[i,j] := i+j; b[j,i] := j-i end end;
res1 := Sum(i, i*i, 1, 10);
res2 := Sum(i, 1/i, 1, 100);
res3 := Sum(i, Sum(j, a[i,j]*b[j,i], 1, 4), 1, 3);
res4 := Sum(i, 1/(i*(i+1)), 1, 50);
outinteger(1, res1); outstring(1, "\n");
outreal(1, res2); outstring(1, "\n");
outinteger(1, res3); outstring(1, "\n");
outreal(1, res4); outstring(1, "\n")
end
