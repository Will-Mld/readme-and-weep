begin
  integer procedure rnd(restart); Boolean restart;
  begin
    own integer s;
    if restart then
      s := 1
    else
      s := 25173 * s + 13849;
    rnd := s - 65536 * (s / 65536)
  end rnd;
  begin
    integer i;
    rnd(true);
    for i := 1 step 1 until 5 do
      begin outinteger(1, rnd(false)); outstring(1, "\n") end
  end
end.
