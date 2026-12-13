begin
  procedure sum(lower, upper : integer; f : procedure);
  integer lower, upper;
  procedure f;
  begin
    integer i;
    i := lower;
    while i <= upper do begin
      f;
      i := i + 1;
    end;
  end;

  procedure test;
  begin
    outinteger(1, 7);
  end;

  sum(1, 3, test);
end.
