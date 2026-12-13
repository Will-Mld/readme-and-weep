begin
  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      outinteger(1, restart); outstring(1, " ");
      outinteger(1, state); outstring(1, "\n");
      state := (25173 * state + 13849) % 65536;
      outinteger(1, state); outstring(1, "\n");
      random := state
    end random;
  begin
    integer i;
    for i := 1 step 1 until 3 do
      begin outinteger(1, random(false)); outstring(1, "\n") end
  end
end
