begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
    begin
      integer procedure B;
        B: begin
             k := k - 1;
             B := A(k, B, x1, x2, x3, x4)
           end;
      if k <= 0 then A := x4 + x5
      else begin
        B;
        A := B
      end
    end;
  begin
    integer i;
    for i := 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 do
      begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
      end
  end
end.
