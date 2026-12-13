begin
  integer i;
  real sum;
  procedure f(i);
    integer i;
    real f;
  begin
    f := i;
  end;
  sum := f(5);
  outreal(1,sum);
  outstring(1,"\n");
  stop
end.
