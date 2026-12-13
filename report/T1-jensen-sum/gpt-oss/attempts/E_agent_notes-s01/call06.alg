begin
  integer i;
  procedure f;
  begin
    outinteger(1, 5);
  end;

  procedure p(f: procedure);
  begin
    f;
  end;

  begin
    p(f);
  end;
end.
