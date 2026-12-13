begin
   integer i;
   function f1: integer;
   begin
      f1 := 2;
   end;
   function A(k: integer; f: function of () integer) : integer;
   begin
      if k <= 0 then
         A := f()
      else
         A := A(k-1, f);
   end;
   for i := 0 step 1 until 11 do
      outinteger(1, A(i, f1));
   outchar(1, "\n");
   stop;
end;
