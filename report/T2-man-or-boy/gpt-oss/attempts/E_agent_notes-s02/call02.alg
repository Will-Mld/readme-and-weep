begin
  function A(k) integer;
    integer k;
    begin
      function B integer;
        begin
          B := k + 1;
        end;
      A := B;
    end;
  integer i, res;
  i := 5;
  res := A(i);
  outinteger(1, res);
  outstring(1, "\n");
end.
