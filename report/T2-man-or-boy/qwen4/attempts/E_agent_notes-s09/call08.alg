begin
  integer procedure B;
    begin
      B := 7
    end;
  begin
    outinteger(1, B());
    outstring(1, "\n");
    outinteger(1, B);
    outstring(1, "\n")
  end
end.
