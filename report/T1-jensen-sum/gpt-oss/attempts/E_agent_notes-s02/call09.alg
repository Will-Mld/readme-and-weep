begin
  integer i;
  real r;
  procedure f(i): real;
  begin
    f := i;
  end;
  r := f(5);
  outreal(1,r);
  outstring(1,"\n");
  stop
end.
