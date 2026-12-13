begin
  procedure A(k) integer;
    integer k;
    begin
      A := k + 1;
    end;
  integer i, res;
  i := 5;
  res := A(i);
  outinteger(1, res);
  outstring(1, "\n");
end.
