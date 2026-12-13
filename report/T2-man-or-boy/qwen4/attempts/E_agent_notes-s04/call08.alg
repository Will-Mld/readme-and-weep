begin
  integer procedure B;
    integer procedure C;
      C: begin end;
    B: begin C end;
  outinteger(1, B)
end
