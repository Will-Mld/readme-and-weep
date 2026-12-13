begin
  integer f;
  function f() integer;
    begin
      f := 42;
    end;
  outinteger(1, f);
  outstring(1, "\n");
end.
