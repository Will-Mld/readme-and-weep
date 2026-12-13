begin
  integer x;
  x := 0;
  procedure p (r);
  value r;
  Boolean r;
  begin
    own integer state;
    if r then state := 1; else state := state + 1;
    p := state;
  end;
  x := p(true);
  outinteger(1, x);
  x := p(false);
  outinteger(1, x);
end
