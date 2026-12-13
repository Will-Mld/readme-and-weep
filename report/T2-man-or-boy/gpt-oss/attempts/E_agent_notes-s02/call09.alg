begin
  function foo(k) integer;
  begin
    foo := k + 1;
  end;
  outinteger(1, foo(3));
  outstring(1, "\n");
end.
