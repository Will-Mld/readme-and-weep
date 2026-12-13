begin
   function f(x);
   integer x;
   begin
      f := x + 1;
   end;
   integer y;
   begin
      y := f(5);
      outinteger(1, y);
   end;
end.
