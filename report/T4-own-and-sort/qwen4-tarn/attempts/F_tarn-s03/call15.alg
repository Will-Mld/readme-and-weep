begin
Boolean procedure less(x, y); integer x, y;
begin Boolean ok; ok:=x<y; less:=ok end less;
procedure sortit(a, n, before); integer n; array a; integer before;
begin integer i, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  w:=a[k]
end
end sortit;
array arr[1:5];
arr[1]:=5; arr[2]:=4; arr[3]:=3; arr[4]:=2; arr[5]:=1;
integer q; q:=7;
sortit(arr, 5, q);
outstring(1, "\n");
end
