begin
  integer procedure F(x);
    integer x;
    begin
      F := x + 1
    end;
  begin
    outinteger(1, F(5));
    outstring(1, "\n")
  end
end.
