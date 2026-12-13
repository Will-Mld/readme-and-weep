begin
  integer procedure f(b); Boolean b;
  begin
    own array s[1:1];
    if b then s[1] := 1
    else s[1] := s[1] + 1;
    f := s[1]
  end f;
  begin
    integer i;
    f(true);
    for i := 1 step 1 until 5 do
      begin outinteger(1, f(false)); outstring(1, "\n") end
  end
end.
