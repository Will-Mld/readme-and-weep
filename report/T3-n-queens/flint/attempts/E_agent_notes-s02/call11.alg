begin
  integer i;
  procedure p is
  begin
    i := i + 1;
  end;
  i := 0;
  p;
  outinteger(1, i);
end
