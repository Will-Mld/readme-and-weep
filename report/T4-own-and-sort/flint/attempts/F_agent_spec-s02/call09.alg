begin
  integer x;
  procedure random (restart);
  value restart;
  Boolean restart;
  begin
    own integer state;
    if restart then state := 1 else state := 2;
    random := state;
  end;
  x := random(true);
  outinteger(1, x);
end
