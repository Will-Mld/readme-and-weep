begin
  integer procedure random(restart);
    value restart; Boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        begin state := (25173 * state + 13849) % 65536 end;
      random := state
    end random;
  begin
    integer i;
    random(true);
    for i := 1 step 1 until 5 do
      begin outinteger(1, random(false)); outstring(1, "\n") end
  end
end
