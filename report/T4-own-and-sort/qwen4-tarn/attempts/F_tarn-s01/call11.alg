begin
integer procedure sort(a, n, b);
integer array a; integer n; Boolean procedure b;
begin integer i, j, v;
for i:=2 step 1 until n do begin v:=a[i]; j:=i-1;
    for j:=i-1 while j>=1 & b(a[j],v) do begin a[j+1]:=a[j]; j:=j-1 end;
    a[j+1]:=v
end
end sort;
Boolean procedure less(x, y); integer x, y; begin less:= x<y end;
integer array A[1:20];
integer k;
for k:=1 step 1 until 20 do A[k]:=k;
sort(A, 20, less);
for k:=1 step 1 until 20 do begin outinteger(1, A[k]) end;
outstring(1, "\n");
outstring(1, "done\n");
end
