begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1 end
      else
        begin state := 2 end;
      random := state
    end;
  begin
    outinteger(1, random(true));
    outinteger(1, random(false));
    outinteger(1, random(false))
  end
end
