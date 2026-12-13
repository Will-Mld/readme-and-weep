begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        state := 25173 * state + 13849;
        state := state - 65536 * (state / 65536);
        random := state
      end
  end;
  begin
    integer i, d;
    d := random(true);
    outinteger(1, d); outstring(1, "\n");
    for i := 1 step 1 until 5 do
      begin outinteger(1, random(false)); outstring(1, "\n") end
  end
end
