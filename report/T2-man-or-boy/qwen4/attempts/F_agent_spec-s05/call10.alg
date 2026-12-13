begin
  integer procedure F(x); integer x;
    outinteger(1, x); outstring(1, " <- F\n"); F := 0;
  integer procedure G(y); integer y;
    G := y;
  begin
    outinteger(1, F(G(7)))
  end;
  F(3)
end
