begin
  integer x;
  function f(x) integer;
  begin
    f := x * 2;
  end;
  outinteger(1, f(5));
  outstring(1, "\n");
end.
