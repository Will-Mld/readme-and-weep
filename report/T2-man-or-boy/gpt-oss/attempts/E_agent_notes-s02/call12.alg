begin
  function foo(x) integer
  begin
    foo := x * 2;
  end;
  outinteger(1, foo(5));
  outstring(1, "\n");
end.
