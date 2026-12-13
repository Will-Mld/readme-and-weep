begin
  integer procedure A(n);
  value n; integer n;
  begin
    integer procedure B;
    begin
      integer procedure C;
      C := 2;
      B := C
    end;
    B := B + n
  end;
  integer i;
  i := A(3);
  outinteger(1, i);
  outstring(1, "\n")
end
