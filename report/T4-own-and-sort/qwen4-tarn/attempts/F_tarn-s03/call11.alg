begin
procedure sortit(a, n); integer n; array a;
begin integer i, j, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  outinteger(1, i); outinteger(1, n);
  for j:=i+1 step 1 until n do outinteger(1, j)
  end;
  outinteger(1, k)
end sortit;
array arr[1:5];
arr[1]:=5; arr[2]:=4; arr[3]:=3; arr[4]:=2; arr[5]:=1;
sortit(arr, 5);
outstring(1, "\n");
end
