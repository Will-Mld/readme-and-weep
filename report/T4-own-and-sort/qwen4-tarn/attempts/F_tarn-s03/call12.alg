begin
procedure sortit(a, n, before); integer n; array a; Boolean procedure before;
begin integer i, j, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  outinteger(1, k);
  w:=a[k];
  outinteger(1, w)
end
end sortit;
array arr[1:5];
arr[1]:=5; arr[2]:=4; arr[3]:=3; arr[4]:=2; arr[5]:=1;
Boolean procedure less(x, y); integer x, y;
begin Boolean ok; ok:=x<y; less:=ok end less;
sortit(arr, 5, less);
outstring(1, "\n");
end
