begin
  procedure test(a,b);
    integer a,b;
    real test;
  begin
    test := a + b;
  end;
  real r;
  r := test(2,3);
  outreal(1,r);
  outstring(1,"\n");
  stop
end.
