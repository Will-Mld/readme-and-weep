begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k; integer k, x2, x3, x4, x5; integer procedure x1;
    begin
      integer procedure B;
        B: begin k := k - 1; A := A(k, B, x1, x2, x3, x4) end;
      if k <= 0 then A := x4 + x5 else B
    end;
  integer i;
  for i := 0 step 1 until 10 do
    begin outinteger(1, A(i, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
