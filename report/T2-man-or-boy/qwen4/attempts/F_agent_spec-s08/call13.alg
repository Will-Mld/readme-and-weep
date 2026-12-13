begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
      B := A(k, B, x1, x2, x3, x4);
    if k <= 0 then A := x4 + x5 else B
  end;
  integer procedure C(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
      B := C(k, B, x1, x2, x3, x4);
    if k <= 0 then C := x4 + x5 else B
  end;
  outstring(1, "start\n");
  outinteger(1, C(1, 2, -3, 1, -1, 4)); outstring(1, "\n");
  outinteger(1, A(1, 2, -3, 1, -1, 4)); outstring(1, "\n")
end
