begin
  integer procedure foo();
  begin
    foo := 1
  end;
  integer x;
  begin
    x := foo();
    outinteger(1, x);
    outstring(1, "\n");
    stop
  end;
end;
