begin
  integer procedure F;
    F: begin outinteger(1, 99); F := 7 end;
  integer procedure G(x); integer x;
    G := x;
  outinteger(1, G(F));
  outstring(1, "\n");
end
