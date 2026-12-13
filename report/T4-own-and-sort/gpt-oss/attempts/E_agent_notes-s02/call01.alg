begin
   integer procedure random ( Boolean restart );
   own integer state;
   begin
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) mod 65536;
      return state
   end;
   procedure sort ( integer array a, integer n, Boolean procedure before(x, y) );
   integer i, j, temp;
   begin
      for i := 1 to n-1 do
         for j := 1 to n-i do
            if before(a[j+1], a[j]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp
            end
   end;
   Boolean procedure beforeLess ( integer x, integer y );
   begin
      return x < y
   end;
   Boolean procedure beforeMod ( integer x, integer y );
   integer t1, t2;
   begin
      t1 := x mod 100;
      t2 := y mod 100;
      if t1 < t2 then
         return true
      else if t1 > t2 then
         return false
      else
         return x > y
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
         outstring(1,"\n")
      end;
      sort(a, 20, beforeMod);
      for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1,"\n")
      end
   end
end.
