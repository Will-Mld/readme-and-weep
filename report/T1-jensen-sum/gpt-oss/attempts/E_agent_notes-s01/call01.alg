begin
  integer i;
  real r;
  procedure test(f: procedure of real);
  begin
    r := f(3);
  end;
end.
