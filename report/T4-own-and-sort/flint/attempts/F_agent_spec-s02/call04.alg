begin
  integer procedure random (r);
  value r;
  begin
    own integer state;
    if r then
      state := 1;
    else
      state := (25173 * state + 13849) % 65536;
    end;
    random := state;
  end;
  x := random(true);
  outinteger(1, x);
  outstring(1, "\n");
  x := random(false);
  outinteger(1, x);
  outstring(1, "\n");
  x := random(false);
  outinteger(1, x);
  outstring(1, "\n");
end
