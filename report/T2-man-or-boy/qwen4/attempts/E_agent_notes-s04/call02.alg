begin
  integer procedure A(k, x4, x5);
    value k; integer k, x4, x5;
    integer procedure B;
      B: begin
        k := k - 1;
        A := A(k, x4, x5)
      end;
    A: if k <= 0 then A := x4 + x5 else A := B;
  outinteger(1, A(3, 2, 5)); outstring(1, "\n")
end
