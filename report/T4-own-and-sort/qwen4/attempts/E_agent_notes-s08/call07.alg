begin
  integer procedure rnd(restart); Boolean restart;
  begin
    own array s[1:1];
    if restart then
      begin s[1] := 1; rnd := 1 end
    else
      begin
        s[1] := 25173 * s[1] + 13849;
        s[1] := s[1] - 65536 * (s[1] / 65536);
        rnd := s[1]
      end
  end rnd;
  begin
    integer i;
    rnd(true);
    for i := 1 step 1 until 5 do
      begin outinteger(1, rnd(false)); outstring(1, "\n") end
  end
end.
