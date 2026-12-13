begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
    integer procedure B;
      begin
        integer t;
        t := A(k-1, B, x1, x2, x3, x4);
        B := t;
        A := t
      end;
    if k <= 0 then A := x4 + x5 else A := B;
  integer i;
  for i := 0 step 1 until 10 do
    begin outinteger(1, A(i, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
