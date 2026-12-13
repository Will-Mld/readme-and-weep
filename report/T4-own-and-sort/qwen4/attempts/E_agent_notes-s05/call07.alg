begin
  integer procedure g;
  begin
    own integer state;
    state := state + 1;
    g := state
  end;
  begin
    integer i, s, d;
    s := 1;
    for i := 1 step 1 until 3 do
      begin
        s := 25173 * s + 13849;
        outinteger(1, s); outstring(1, "\n");
        s := s - 65536 * (s / 65536);
        outinteger(1, s); outstring(1, "\n");
        d := g;
        outinteger(1, d); outstring(1, "\n")
      end
  end
end
