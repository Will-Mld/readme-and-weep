begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    begin
      k := k - 1;
      outinteger(1, k);
      outstring(1, ": call\n");
      A := A(k, B, x1, x2, x3, x4)
    end;
    if k <= 0 then begin outinteger(1, x4); outinteger(1, x5); outstring(1, " sum\n") end
                   else A := B
  end;
  integer k;
  for k := 0 step 1 until 3 do
    begin
      outinteger(1, A(k, 2, -3, 1, -1, 4));
      outstring(1, "\n")
    end
end
