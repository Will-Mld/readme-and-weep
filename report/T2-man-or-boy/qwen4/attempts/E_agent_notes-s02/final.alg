begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
    begin
      integer procedure B;
        begin
          k := k - 1;
          A := A(k, B, x1, x2, x3, x4);
          B := A
        end;
      begin
        if k <= 0 then A := x4 + x5 else A := B
      end
    end;
  integer i;
  for i := 0 step 1 until 10 do
    begin outinteger(1, A(i, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
