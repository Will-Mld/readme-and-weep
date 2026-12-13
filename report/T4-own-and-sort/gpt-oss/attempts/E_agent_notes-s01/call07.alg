begin
  integer procedure foo(a: integer) value;
  begin
    foo := a + 1
  end;
  integer x;
  begin
    x := foo(5);
    outinteger(1, x);
    outstring(1, "\n");
    stop
  end;
end;
