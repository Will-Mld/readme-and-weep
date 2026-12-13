integer procedure random(restart); Boolean restart;
begin own integer s;
  if restart then begin s:=1; random:=1 end
  else begin s:=(25173*s+13849)%65536; random:=s end
end random;

Boolean procedure less(x, y); integer x, y;
less := x < y;

Boolean procedure modless(x, y); integer x, y;
modless := (x % 100) < (y % 100) | ((x % 100) = (y % 100) & x > y);

procedure sort(a, n, before); integer array a; integer n; Boolean procedure before;
begin integer i, j, w;
  for i:=2 step 1 until n do
    begin j:=i;
    Back: if j>1 then
            if before(a[j], a[j-1]) then
              begin w:=a[j]; a[j]:=a[j-1]; a[j-1]:=w; j:=j-1; goto Back end
    end
end sort;

begin
  integer array a[1:20]; integer i;
  random(true);
  for i:=1 step 1 until 20 do a[i]:=random(false);
  sort(a, 20, less);
  for i:=1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, modless);
  for i:=1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end
end
