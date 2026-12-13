begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) % 65536;
      random := state
    end;
  begin
    outinteger(1, random(true));
    outinteger(1, random(false));
    outinteger(1, random(false));
    outinteger(1, random(false))
  end
end
