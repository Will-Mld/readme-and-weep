begin
  integer procedure f(restart); Boolean restart;
  begin
    own integer state;
    if restart then state := 1 else state := state + 1;
    f := state
  end;
  begin
    integer i, d;
    d := f(true);
    outinteger(1, d); outstring(1, "\n");
    for i := 1 step 1 until 5 do
      begin outinteger(1, f(false)); outstring(1, "\n") end
  end
end
