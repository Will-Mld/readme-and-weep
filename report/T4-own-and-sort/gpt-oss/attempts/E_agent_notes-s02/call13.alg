begin
   integer array a[1:2];
   integer n;
   function less(x, y);
   integer x, y;
   begin
      less := x < y;
   end;
   procedure sort(a, n, before);
   integer array a;
   integer n;
   Boolean function before;
   begin
      if before(a[1], a[2]) then
         a[1] := a[1] + 1;
   end;
   begin
      a[1] := 2; a[2] := 1; n := 2;
      sort(a, n, less);
      outinteger(1, a[1]); outstring(1, " "); outinteger(1, a[2]); outstring(1, "\n");
   end;
end.
