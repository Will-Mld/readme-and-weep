begin
  procedure sum(low, high, f, result);
    integer low, high;
    procedure f(integer);
    real result;
  begin
    result := 0.0;
  end;
  integer a,b;
  a := 5; b := 6;
  sum(a,b,a,b);
  stop
end.
