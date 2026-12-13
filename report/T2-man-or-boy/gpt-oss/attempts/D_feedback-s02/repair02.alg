begin
  procedure A (k, x1, x2, x3, x4, x5);
     integer k;
     integer procedure x1;
     integer procedure x2;
     integer procedure x3;
     integer procedure x4;
     integer procedure x5;
     begin
       procedure B;
       begin
         k := k - 1;
         B := A(k, B, x1, x2, x3, x4);
         A := B
       end B;
       if k <= 0 then
         A := x4 + x5
       else
         A := B
     end A;
  procedure const2;
     begin
       const2 := 2
     end const2;
  procedure constNeg3;
     begin
       constNeg3 := -3
     end constNeg3;
  procedure const1;
     begin
       const1 := 1
     end const1;
  procedure constNeg1;
     begin
       constNeg1 := -1
     end constNeg1;
  procedure const4;
     begin
       const4 := 4
     end const4;
  integer i;
  for i := 0 step 1 until 10 do
    begin
      outinteger(1, A(i, const2, constNeg3, const1, constNeg1, const4));
      outchar(1, "\n", 1)
    end
end
