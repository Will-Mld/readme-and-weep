begin
  integer procedure A(k, x);
    integer k, x;
    begin
      integer procedure B;
        begin B := k + x end;
      begin
        if k <= 0 then A := 0 else A := B
      end
    end;
  outinteger(1, A(3, 5));
  outstring(1, "\n")
end
