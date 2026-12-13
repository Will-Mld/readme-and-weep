Boolean procedure less(x, y); integer x, y;
begin outinteger(1, x); outstring(1, " "); outinteger(1, y); outstring(1, "\n");
  less := x < y end;

procedure sort(a, n, before); integer array a; integer n; Boolean procedure before;
begin integer i, j, w;
  for i:=2 step 1 until n do
    begin j:=i;
      if before(a[j], a[j-1]) then
        begin w:=a[j]; a[j]:=a[j-1]; a[j-1]:=w; j:=j-1 end
    end
end sort;

begin
  integer array a[1:5]; integer i;
  a[1]:=5; a[2]:=3; a[3]:=5; a[4]:=1; a[5]:=4;
  sort(a, 5, less);
  for i:=1 step 1 until 5 do begin outinteger(1, a[i]); outstring(1, "\n") end
end
