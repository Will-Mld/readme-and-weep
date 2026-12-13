begin integer i, j, res3;
integer array a[1:3,1:4], b[1:4,1:3];
real procedure Sum(v, s, lo, hi);
    value lo, hi;
    integer v;
    integer lo, hi;
    begin real total;
    total := 0;
    for v := lo step 1 until hi do total := total + (s);
    Sum := total
end Sum;
j := 1;
for i := 1 step 1 until 3 do begin a[i,j] := i+j; b[j,i] := j-i end;
outinteger(1, Sum(i, i*i, 1, 3)); outstring(1, "\n");
outinteger(1, Sum(j, j*j, 1, 4)); outstring(1, "\n");
outinteger(1, Sum(i, a[i,1]*b[1,i], 1, 3)); outstring(1, "\n");
res3 := Sum(i, Sum(j, a[i,j]*b[j,i], 1, 4), 1, 3);
outinteger(1, res3)
end
