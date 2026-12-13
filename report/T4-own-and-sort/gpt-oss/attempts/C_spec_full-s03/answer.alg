begin
   integer array a[1:20];
   integer i;

   procedure random(restart); value r; integer r; Boolean restart;
   begin
      own integer state;
      if restart then
         state := 1
      else
         begin
            integer temp, q;
            temp := 25173 * state + 13849;
            q := temp ÷ 65536;
            state := temp - 65536 * q
         end;
      r := state
   end random

   procedure less(x, y); value l; integer x, y; Boolean l;
   begin
      l := x < y
   end less

   procedure lessmod(x, y); value l; integer x, y; Boolean l;
   begin
      integer r1, r2;
      r1 := x - 100 * (x ÷ 100);
      r2 := y - 100 * (y ÷ 100);
      if r1 < r2 then
         l := true
      else
         if r1 = r2 then
            l := x > y
         else
            l := false
   end lessmod

   procedure sort(a, n, before); integer n; Booleanprocedure before;
   begin
      integer temp, i, j;
      for i := 1 step 1 until n-1 do
         for j := 1 step 1 until n-i do
            if before(a[j], a[j+1]) then
               begin
                  temp := a[j];
                  a[j] := a[j+1];
                  a[j+1] := temp
               end
   end sort

   random(true);
   for i := 1 step 1 until 20 do
      a[i] := random(false);
   sort(a, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   sort(a, 20, lessmod);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   stop
end
