begin integer array a[1:20];
   integer i;
   integer procedure random(restart); Boolean restart;
      begin own integer st;
         if restart then
            begin st := 1; random := 1 end
         else
            begin st := 25173 * st + 13849;
                  st := st - 65536 * (st % 65536);
                  random := st
            end
      end;
   procedure sort(a, n, before);
      integer array a; integer n; Boolean procedure before;
      begin integer i, j, t;
         for i := 1 step 1 until n - 1 do
            for j := 1 step 1 until n - i do
               if before(a[j + 1], a[j]) then
                  begin t := a[j]; a[j] := a[j + 1]; a[j + 1] := t end
      end;
   Boolean procedure less(x, y); integer x, y;
      begin less := x < y end;
   Boolean procedure modord(x, y); integer x, y;
      begin modord := (x - 100 * (x % 100) < y - 100 * (y % 100)) |
                      ((x - 100 * (x % 100) = y - 100 * (y % 100)) & (x > y))
      end;
   i := random(true);
   for i := 1 step 1 until 20 do a[i] := random(false);
   sort(a, 20, less);
   for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
   sort(a, 20, modord);
   for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
end
