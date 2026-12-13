begin
integer procedure random(r); Boolean r;
begin own integer state;
if r then begin state:=1; random:=1 end else begin state:=25173*state+13849; random:=state%65536 end
end random;

Boolean procedure less(x, y); integer x, y;
begin Boolean ok; ok:=x<y; less:=ok end less;

Boolean procedure less2(x, y); integer x, y;
begin integer mx, my;
mx:=x-100*(x%100);
my:=y-100*(y%100);
less2:=(mx<my)|((mx=my)&x>y)
end less2;

array arr[1:20];
integer i, j, k, w, n;
procedure sortit(n, before); integer n; Boolean procedure before;
begin integer i, j, k, w;
for i:=1 step 1 until n do begin
  k:=i;
  for j:=i+1 step 1 until n do if before(arr[j], arr[k]) then k:=j
  end;
  w:=arr[k];
  arr[k]:=arr[i];
  arr[i]:=w
end
end sortit;

random(true);
for i:=1 step 1 until 20 do arr[i]:=random(false);
sortit(20, less);
for i:=1 step 1 until 20 do outinteger(1, arr[i]); outstring(1, "\n");
sortit(20, less2);
for i:=1 step 1 until 20 do outinteger(1, arr[i]); outstring(1, "\n");
end
