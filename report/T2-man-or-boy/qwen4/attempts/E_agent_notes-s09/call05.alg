begin
  integer procedure B;
  B: begin outinteger(1, 42); outstring(1, "\n") end;
  begin
    B;
    outinteger(1, B);
    outstring(1, "\n")
  end
end.
