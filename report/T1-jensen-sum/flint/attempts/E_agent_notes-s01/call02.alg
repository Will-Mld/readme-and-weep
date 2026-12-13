begin
  integer i;
  i := 3;
  procedure double(x: integer);
    x := x * 2;
  end;
  double(i);
  outinteger(1, i);
end
