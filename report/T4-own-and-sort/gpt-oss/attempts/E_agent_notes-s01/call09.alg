begin
  integer procedure foo(a: integer; b: integer) integer;
  begin
    foo := a + b
  end;
  integer x;
  begin
    x := foo(3, 4);
    outinteger(1, x);
    outstring(1, "\n");
    stop
  end;
end;
