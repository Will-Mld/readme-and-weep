begin
   integer array a[1:20];
   integer i;

   integer procedure rem(x, y);
      integer x, y;
      rem := x - (x % y) * y;

   integer procedure random(restart);
      Boolean restart;
      begin
         own integer state;
         if restart then
            begin
               state := 1;
               random := 1
            end
         else
            begin
               state := rem(25173 * state + 13849, 65536);
               random := state
            end
      end;

   Boolean procedure less(x, y);
      integer x, y;
      begin
         less := x < y
      end;

   Boolean procedure modorder(x, y);
      integer x, y;
      begin
         modorder := (rem(x, 100) < rem(y, 100)) |
                     ((rem(x, 100) = rem(y, 100)) & (x > y))
      end;

   procedure sort(a, n, before);
      value n;
      integer n;
      integer array a;
      Boolean procedure before;
      begin
         integer i, j, t;
         for i := 1 step 1 until n - 1 do
            for j := 1 step 1 until n - i do
               if ¬before(a[j], a[j + 1]) then
                  begin
                     t := a[j];
                     a[j] := a[j + 1];
                     a[j + 1] := t
                  end
      end;

   i := random(true);

   for i := 1 step 1 until 20 do
      a[i] := random(false);

   sort(a, 20, less);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;

   sort(a, 20, modorder);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end
end
