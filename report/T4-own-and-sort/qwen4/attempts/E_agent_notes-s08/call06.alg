begin
  integer procedure random(restart); Boolean restart;
  begin
    own array s[1:1];
    if restart then
      begin s[1] := 1; random := 1 end
    else
      begin
        s[1] := 25173 * s[1] + 13849;
        s[1] := s[1] - 65536 * (s[1] / 65536);
        random := s[1]
      end
  end random;
  begin
    integer i;
    random(true);
    for i := 1 step 1 until 5 do
      begin outinteger(1, random(false)); outstring(1, "\n") end
  end
end.
