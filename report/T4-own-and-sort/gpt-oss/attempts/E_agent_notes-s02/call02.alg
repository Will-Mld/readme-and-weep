begin
   integer procedure random(restart: Boolean);
   own integer state;
   begin
      if restart then
         state := 1;
      else
         state := (25173 * state + 13849) mod 65536;
      random := state;
   end;

   procedure sort(a: integer array; n: integer; before: Boolean procedure(x: integer, y: integer));
   integer i, j, temp;
   begin
      for i := 1 to n-1 do
         for j := 1 to n-i do
            if before(a[j+1], a[j]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp;
            end;
   end;

   Boolean procedure beforeLess(x: integer, y: integer);
   begin
      beforeLess := x < y;
   end;

   Boolean procedure beforeMod(x: integer, y: integer);
   integer t1, t2;
   begin
      t1 := x mod 100;
      t2 := y mod 100;
      if t1 < t2 then
         beforeMod := true;
      else if t1 > t2 then
         beforeMod := false;
      else
         beforeMod := x > y;
   end;

   integer array a[1:20];
   integer i;
   begin
      random(true);
      for i := 1 to 20 do
         a[i] := random(false);
      sort(a, 20, beforeLess);
      for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1,"\n");
      end;
      sort(a, 20, beforeMod);
      for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1,"\n");
      end;
   end;
end.
