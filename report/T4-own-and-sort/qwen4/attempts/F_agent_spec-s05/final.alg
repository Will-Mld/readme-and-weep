begin
  integer procedure random(restart); Boolean restart;
    begin own integer s;
      integer m;
      if restart then
        begin s:=1; random:=1 end
      else
        begin
          m := 25173*s + 13849;
          s := m - (m % 65536) * 65536;
          random := s
        end
    end random;

  procedure sort(a, n, ord);
    integer array a; integer n; Boolean procedure ord;
    begin integer i, k, x;
      for i:=2 step 1 until n do
        begin x:=a[i]; k:=i;
          L: if k>1 then
               if !ord(a[k-1], x) then
                 begin a[k]:=a[k-1]; k:=k-1; goto L end;
             a[k]:=x
        end
    end sort;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure modord(x, y); integer x, y;
    modord := (x-(x%100)*100) < (y-(y%100)*100)
              | ((x-(x%100)*100) = (y-(y%100)*100)) & x > y;

  integer array a[1:20];
  integer i;
  random(true);
  for i:=1 step 1 until 20 do a[i]:=random(false);
  sort(a, 20, less);
  for i:=1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, modord);
  for i:=1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end
