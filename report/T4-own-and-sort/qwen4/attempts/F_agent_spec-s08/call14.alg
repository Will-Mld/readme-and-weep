Boolean procedure less(x, y); integer x, y;
less := x < y;

procedure sort(a, n, before); integer array a; integer n; Boolean procedure before;
begin integer i, j, w;
  outinteger(1, n); outstring(1, "\n");
  for i:=2 step 1 until n do
    begin j:=i;
      outinteger(1, i); outstring(1, "\n");
      outstring(1, "A\n");
      outinteger(1, a[1]); outstring(1, "\n")
    end
end sort;

begin
  integer array a[1:5]; integer i;
  a[1]:=5; a[2]:=3; a[3]:=5; a[4]:=1; a[5]:=4;
  sort(a, 5, less);
  for i:=1 step 1 until 5 do begin outinteger(1, a[i]); outstring(1, "\n") end
end
