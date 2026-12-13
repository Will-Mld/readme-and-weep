begin
  integer i;
  real r;
  procedure sum(i) result(sum); integer i; real sum;
  begin
    sum := i;
  end;
  r := sum(5);
  outreal(1,r);
  outstring(1,"\n");
  stop
end.
