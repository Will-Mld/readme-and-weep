begin
  integer procedure A(k, x1, x2, x3, x4, x5);
  value k;
  integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    begin
      k := k - 1;
      A := A(k, B, x1, x2, x3, x4)
    end;
    outstring(1, "enter k=");
    outinteger(1, k);
    outstring(1, " x4=");
    outinteger(1, x4);
    outstring(1, " x5=");
    outinteger(1, x5);
    outstring(1, "\n");
    if k <= 0 then
      A := x4 + x5
    else
      A := B;
    outstring(1, "exit result=");
    outinteger(1, A);
    outstring(1, "\n")
  end;
  outinteger(1, A(1, 2, -3, 1, -1, 4));
  outstring(1, "\n")
end
