begin
Boolean procedure less(x, y); integer x, y;
begin Boolean ok; ok:=x<y; less:=ok end less;
procedure sortit(a, n, before); integer n; array a; Boolean procedure before;
begin integer i, j, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  w:=a[k]
end
end sortit;
array arr[1:5];
arr[1]:=5; arr[2]:=4; arr[3]:=3; arr[4]:=2; arr[5]:=1;
sortit(arr, 5, less);
outstring(1, "\n");
outinteger(1, arr[1]); outinteger(1, arr[2]); outinteger(1, arr[3]); outinteger(1, arr[4]); outinteger(1, arr[5]);
outstring(1, "\n");
end
