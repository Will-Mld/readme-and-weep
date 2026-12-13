begin
  integer procedure A(k);
    value k; integer k;
    integer procedure B();
    B: begin k := k - 1; A := A(k) end;
    if k <= 0 then A := 1 else A := B;
  outinteger(1, A(3)); outstring(1, "\n")
end
