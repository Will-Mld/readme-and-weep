begin
   integer procedure const2;
   begin
      const2 := 2;
   end;

   integer procedure const_neg3;
   begin
      const_neg3 := -3;
   end;

   integer procedure const1;
   begin
      const1 := 1;
   end;

   integer procedure const_neg1;
   begin
      const_neg1 := -1;
   end;

   integer procedure const4;
   begin
      const4 := 4;
   end;

   integer procedure A(k: integer; x1, x2, x3, x4, x5: procedure of () integer);
   begin
      integer procedure B;
      begin
         k := k - 1;
         B := A(k, B, x1, x2, x3, x4);
         A := B;
      end;
      if k <= 0 then
         A := x4 + x5
      else
         B;
   end;

   integer i;
   for i := 0 step 1 until 11 do
   begin
      outinteger(1, A(i, const2, const_neg3, const1, const_neg1, const4));
      outstring(1, "\n");
   end;
   stop;
end;
