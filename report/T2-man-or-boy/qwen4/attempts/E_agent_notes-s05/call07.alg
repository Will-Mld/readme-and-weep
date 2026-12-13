begin
  integer procedure A(k);
  value k; integer k;
  begin
    integer procedure B;
    begin
      k := k - 1;
      A := A(k)
    end;
    if k <= 0 then
      A := 7
    else
      A := A(k)
  end;
  outinteger(1, A(0));
  outstring(1, "\n");
  outinteger(1, A(1));
  outstring(1, "\n");
  outinteger(1, A(3));
  outstring(1, "\n")
end
