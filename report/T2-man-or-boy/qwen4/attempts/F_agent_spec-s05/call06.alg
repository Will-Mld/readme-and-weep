begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
    value k;
  begin
    integer procedure B;
    begin
      k := k - 1;
      A := A(k, B, x1, x2, x3, x4)
    end;
    if k <= 0 then A := x4 + x5 else A := B
  end;
  integer procedure B;
  begin
    outinteger(1, 0); outstring(1, "\n")
  end;
  integer k;
  for k := 0 step 1 until 10 do
    begin
      outinteger(1, A(k, 2, -3, 1, -1, 4));
      outstring(1, "\n")
    end
end
