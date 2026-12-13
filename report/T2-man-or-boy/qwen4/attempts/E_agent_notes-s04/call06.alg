begin
  integer procedure A(k);
    value k; integer k;
    integer procedure B;
      integer procedure C;
        C: begin end;
    B: begin C; end;
    if k <= 0 then A := 1 else B;
  outinteger(1, A(3)); outstring(1, "\n")
end
