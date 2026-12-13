begin
  integer procedure A(k, p2, x3, x4, x5);
    value k;
    integer k, p2, x3, x4, x5;
    integer procedure B;
      begin
        integer t;
        k := k - 1;
        t := A(k, 0, p2, x3, x4);
        A := t
      end;
    if k <= 0 then A := x4 + x5 else B
  integer i;
  for i := 0 step 1 until 10 do
    begin outinteger(1, A(i, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
