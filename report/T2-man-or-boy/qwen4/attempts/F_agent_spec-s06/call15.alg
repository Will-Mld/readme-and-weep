begin
  integer procedure A(k, x1, x2, x3, x4, x5);
  value k;
  integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    B := A(k-1, B, x1, x2, x3, x4);
    A := if k <= 0 then x4 + x5 else B
  end A;
  outinteger(1, A(0, 2, -3, 1, -1, 4));
  outstring(1, "\n");
  outinteger(1, A(1, 2, -3, 1, -1, 4));
  outstring(1, "\n");
  outinteger(1, A(2, 2, -3, 1, -1, 4));
  outstring(1, "\n");
  outinteger(1, A(3, 2, -3, 1, -1, 4));
  outstring(1, "\n")
end
