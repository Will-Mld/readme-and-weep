Boolean procedure less(x, y); integer x, y;
less := x < y;

procedure sort(a, n, before); integer array a; integer n; Boolean procedure before;
begin integer i, j, w;
  for i:=2 step 1 until n do
    begin j:=i;
    Back: if j>1 & before(a[j], a[j-1]) then
          begin w:=a[j]; a[j]:=a[j-1]; a[j-1]:=w; j:=j-1; goto Back end
    end
end sort;

begin
  integer array a[1:5]; integer i;
  a[1]:=5; a[2]:=3; a[3]:=5; a[4]:=1; a[5]:=4;
  sort(a, 5, less);
  for i:=1 step 1 until 5 do begin outinteger(1, a[i]); outstring(1, "\n") end
end
