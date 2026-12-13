begin
  integer procedure A(k, x);
    integer k, x;
    begin
      integer procedure B;
        begin
          k := k - 1;
          A := A(k, x);
          B := A
        end;
      begin
        if k <= 0 then A := x else A := B
      end
    end;
  outinteger(1, A(3, 5));
  outstring(1, "\n")
end
