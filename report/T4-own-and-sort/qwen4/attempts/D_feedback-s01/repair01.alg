begin
   integer procedure random(restart); Boolean restart;
      begin own integer state;
         if restart then state := 1
         else state := (25173 * state + 13849) % 65536;
         random := state
      end random;

   Boolean procedure less(x, y); integer x, y;
      less := x < y;

   Boolean procedure modless(x, y); integer x, y;
      modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));

   procedure sort(a, n, before);
      integer array a; integer n; Boolean procedure before;
      begin integer i, j, m, t;
         for i := 1 step 1 until n - 1 do
            begin
               m := i;
               for j := i + 1 step 1 until n do
                  if before(a[j], a[m]) then m := j;
               if m != i then
                  begin t := a[i]; a[i] := a[m]; a[m] := t end
            end
      end sort;

   integer array A[1:20];
   integer i;

   random(true);
   for i := 1 step 1 until 20 do A[i] := random(false);

   sort(A, 20, less);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end;

   sort(A, 20, modless);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end
end
