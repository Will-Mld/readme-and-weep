begin
  integer procedure A(k, x4, x5); value k; integer k, x4, x5;
  begin integer procedure B;
    B: begin k := k - 1 end;
    B; A := x4 + x5
  end
end
outinteger(1, A(3, 7, 1))
