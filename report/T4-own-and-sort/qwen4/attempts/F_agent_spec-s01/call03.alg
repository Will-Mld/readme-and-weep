begin
  integer procedure f(x);
  integer x;
  begin
    own integer st;
    st := st + x;
    f := st
  end f;
  integer procedure g(x);
  integer x;
  begin
    g := x * 2
  end g;
  integer k;
  k := f(5); outinteger(1, f(1)); outstring(1, "\n");
  outinteger(1, g(3)); outstring(1, "\n")
end
