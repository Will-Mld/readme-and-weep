begin
   /* ---------- 1. random function ---------- */
   integer function random(restart);
   Boolean restart;
   own integer state;
   begin
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) mod 65536;
      random := state
   end;

   /* ---------- 2. generic sort procedure ---------- */
   procedure sort(a, n, before);
   integer array a;
   integer n;
   Boolean function before(x, y);
   integer x, y;
   begin
      integer i, j, temp;
      for i := 1 to n-1 do
         for j := 1 to n-i do
            if before(a[j+1], a[j]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp
            end
   end;

   /* ---------- comparison functions ---------- */
   Boolean function less(x, y);
   integer x, y;
   begin
      less := x < y
   end;

   Boolean function modLess(x, y);
   integer x, y;
   begin
      integer tx, ty;
      tx := x mod 100;
      ty := y mod 100;
      if tx < ty then
         modLess := true
      else if tx > ty then
         modLess := false
      else
         modLess := x > y
   end;

   /* ---------- main program ---------- */
   integer array a[1:20];
   integer i, n;
   begin
      random(true);          /* initialize generator */
      for i := 1 to 20 do
         a[i] := random(false);

      n := 20;
      sort(a, n, less);      /* first sort (ascending) */
      for i := 1 to n do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;

      sort(a, n, modLess);   /* second sort (mod 100) */
      for i := 1 to n do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end
   end
end.
