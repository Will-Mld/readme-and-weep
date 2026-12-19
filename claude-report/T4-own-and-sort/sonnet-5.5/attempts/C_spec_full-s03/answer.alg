begin
   integer array v[1:20];
   integer i, dummy;

   integer procedure random(restart);
      value restart;
      Boolean restart;
   begin
      own integer state;
      integer t;
      if restart then
         state := 1
      else
      begin
         t := 25173 * state + 13849;
         state := t - (t % 65536) * 65536
      end;
      random := state
   end random;

   procedure sort(a, n, before);
      value n;
      integer array a;
      integer n;
      Boolean procedure before;
   begin
      integer i, j, key;
      Boolean moving;
      for i := 2 step 1 until n do
      begin
         key := a[i];
         j := i - 1;
         moving := true;
         for j := j while moving do
         begin
            if j < 1 then
               moving := false
            else if before(key, a[j]) then
            begin
               a[j+1] := a[j];
               j := j - 1
            end
            else
               moving := false
         end;
         a[j+1] := key
      end
   end sort;

   Boolean procedure less(x, y);
      value x, y;
      integer x, y;
   less := x < y;

   Boolean procedure lastdigits(x, y);
      value x, y;
      integer x, y;
   begin
      integer p, q;
      p := x - (x % 100) * 100;
      q := y - (y % 100) * 100;
      lastdigits := p < q | (p = q & x > y)
   end lastdigits;

   procedure print(a, n);
      value n;
      integer array a;
      integer n;
   begin
      integer i;
      for i := 1 step 1 until n do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end
   end print;

   dummy := random(true);
   for i := 1 step 1 until 20 do
      v[i] := random(false);

   sort(v, 20, less);
   print(v, 20);

   sort(v, 20, lastdigits);
   print(v, 20)
end
