begin
  for k := 0 to 10
    outinteger(0, A(k, 2, -3, 1, -1, 4));
  stop
end

integer procedure A(k, x1, x2, x3, x4, x5);
  integer k; integer x1; integer x2; integer x3; integer x4; integer x5;
  begin
    if k <= 0 then A := x4 + x5
    else A := B
  end

integer procedure B;
  k := k - 1;
  B := A(k, B, x1, x2, x3, x4)
