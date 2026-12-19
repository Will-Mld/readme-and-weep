begin
integer i, v;
integer array arr[1:20];
integer procedure random (restart); value restart; Boolean restart;
begin own integer state; integer t;
  if restart then begin state:=1; random:=1 end
  else begin t:=25173*state+13849; state:=t-65536*(t%65536); random:=state end
end;
procedure sort (b, n, before); value n;
integer array b; integer n; Boolean procedure before;
begin integer i, k, m, t;
  for i:=1 step 1 until n-1 do
  begin
    m:=i;
    for k:=i+1 step 1 until n do if before(b[k], b[m]) then m:=k;
    t:=b[i]; b[i]:=b[m]; b[m]:=t
  end
end;
Boolean procedure lessf (x, y); value x, y; integer x, y;
  lessf:=x<y;
Boolean procedure modord (x, y); value x, y; integer x, y;
begin integer rx, ry;
  rx:=x-100*(x%100); ry:=y-100*(y%100);
  modord:=(rx<ry) | ((rx=ry) & (x>y))
end;
v:=random(true);
for i:=1 step 1 until 20 do arr[i]:=random(false);
sort(arr, 20, lessf);
for i:=1 step 1 until 20 do begin outinteger(1, arr[i]); outstring(1, "\n") end;
sort(arr, 20, modord);
for i:=1 step 1 until 20 do begin outinteger(1, arr[i]); outstring(1, "\n") end
end
