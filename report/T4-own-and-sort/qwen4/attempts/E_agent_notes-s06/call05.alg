begin
  integer procedure f(x); integer x;
    f := x % 100;
  begin
    outinteger(1, f(12345))
  end
end
