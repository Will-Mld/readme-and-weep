begin
  integer i;
  real r;
  procedure f(i): real; integer i;
  begin
    f := i;
  end;
  r := f(5);
  outreal(1,r);
  outstring(1,"\n");
  stop
end.
