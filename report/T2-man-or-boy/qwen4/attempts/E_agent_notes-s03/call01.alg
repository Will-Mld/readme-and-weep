begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k; integer k, x1, x2, x3, x4, x5;
    begin
      integer procedure B;
        B: begin k := k - 1; A(k, B, x1, x2, x3, x4) end;
      A: if k <= 0 then A := x4 + x5 else B
    end;
  integer n;
  for n := 0 step 1 until 10 do
    begin outinteger(1, A(n, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
