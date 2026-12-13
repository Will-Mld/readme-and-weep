begin
procedure sortit(a, n); integer n; array a;
begin integer i, j, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  for j:=i+1 step 1 until n do if a[j]<a[k] then k:=j
  end;
  w:=a[k];
  a[k]:=a[i];
  a[i]:=w
end sortit;
array arr[1:5];
integer i;
arr[1]:=5; arr[2]:=4; arr[3]:=3; arr[4]:=2; arr[5]:=1;
sortit(arr, 5);
for i:=1 step 1 until 5 do outinteger(1, arr[i]); outstring(1, "\n");
end
