begin
integer i, k, t;
integer array arr[1:20];
integer procedure random (restart); value restart; Boolean restart;
begin own integer state;
if restart then state:=1 else state:=(25173*state+13849)-65536*((25173*state+13849)%65536);
random:=state
end;
procedure sortarr (a, n, before); value n; integer array a; integer n; Boolean procedure before;
begin integer i, j, t;
for i:=1 step 1 until n-1 do for j:=1 step 1 until n-i do if before(a[j+1], a[j]) then begin t:=a[j]; a[j]:=a[j+1]; a[j+1]:=t end
end;
Boolean procedure cmp1 (x, y); value x, y; integer x, y;
cmp1:=(x<y);
Boolean procedure cmp2 (x, y); value x, y; integer x, y;
begin integer p, q;
p:=x-100*(x%100); q:=y-100*(y%100);
cmp2:=(p<q) | ((p=q) & (x>y))
end;
t:=random(true);
for k:=1 step 1 until 20 do arr[k]:=random(false);
sortarr(arr, 20, cmp1);
for k:=1 step 1 until 20 do begin outinteger(1, arr[k]); outstring(1, "\n") end;
sortarr(arr, 20, cmp2);
for k:=1 step 1 until 20 do begin outinteger(1, arr[k]); outstring(1, "\n") end
end
