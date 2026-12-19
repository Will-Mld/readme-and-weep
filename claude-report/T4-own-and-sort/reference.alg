begin
   comment T4 reference: own state, comparison passed as a procedure, mod via integer division;
   integer procedure random(restart);
      value restart; Boolean restart;
   begin
      own integer state;
      if restart then state := 1
      else
      begin
         integer t;
         t := 25173 * state + 13849;
         state := t - (t % 65536) * 65536
      end;
      random := state
   end random;

   procedure sort(a, n, before);
      value n;
      integer array a; integer n; Boolean procedure before;
   begin
      integer i, j, x;
      for i := 2 step 1 until n do
      begin
         x := a[i]; j := i - 1;
      shift:
         if j >= 1 then
         begin
            if before(x, a[j]) then
            begin
               a[j + 1] := a[j]; j := j - 1; go to shift
            end
         end;
         a[j + 1] := x
      end
   end sort;

   Boolean procedure less(x, y);
      value x, y; integer x, y;
      less := x < y;

   Boolean procedure bymod(x, y);
      value x, y; integer x, y;
   begin
      integer mx, my;
      mx := x - (x % 100) * 100;
      my := y - (y % 100) * 100;
      bymod := mx < my | (mx = my & x > y)
   end bymod;

   integer array v[1:20];
   integer i, r;

   r := random(true);
   for i := 1 step 1 until 20 do v[i] := random(false);
   sort(v, 20, less);
   for i := 1 step 1 until 20 do begin outinteger(1, v[i]); outstring(1, "\n") end;
   sort(v, 20, bymod);
   for i := 1 step 1 until 20 do begin outinteger(1, v[i]); outstring(1, "\n") end
end
