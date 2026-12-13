begin integer i, j;
integer array a[1:3,1:4], b[1:4,1:3];
for i := 1 step 1 until 3 do begin a[i,j] := i+j; b[j,i] := j-i end;
outinteger(1, a[1,1]); outstring(1, "\n");
outinteger(1, b[4,3]); outstring(1, "\n")
end
