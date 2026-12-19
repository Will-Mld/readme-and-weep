begin
   integer array data[1:20];
   integer i, dummy;

   integer procedure random(restart);
      value restart; Boolean restart;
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
      integer p, q, key;
      for p := 2 step 1 until n do
      begin
         key := a[p];
         q := p - 1;
   shift:
         if q >= 1 then
         begin
            if before(key, a[q]) then
            begin
               a[q + 1] := a[q];
               q := q - 1;
               goto shift
            end
         end;
         a[q + 1] := key
      end
   end sort;

   Boolean procedure less(x, y);
      value x, y; integer x, y;
      less := x < y;

   Boolean procedure bymod(x, y);
      value x, y; integer x, y;
   begin
      integer rx, ry;
      rx := x - (x % 100) * 100;
      ry := y - (y % 100) * 100;
      bymod := rx < ry | (rx = ry & x > y)
   end bymod;

   procedure print(a, n);
      value n; integer array a; integer n;
   begin
      integer p;
      for p := 1 step 1 until n do
      begin
         outinteger(1, a[p]);
         outstring(1, "\n")
      end
   end print;

   dummy := random(true);
   for i := 1 step 1 until 20 do
      data[i] := random(false);

   sort(data, 20, less);
   print(data, 20);

   sort(data, 20, bymod);
   print(data, 20)
end
