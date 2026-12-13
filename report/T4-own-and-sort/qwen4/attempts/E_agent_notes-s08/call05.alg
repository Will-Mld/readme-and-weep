begin
  integer procedure f(n); value n; integer n;
  begin
    own array s[1:1];
    own integer c;
    c := c + 1;
    s[1] := s[1] + n;
    f := c * 100 + s[1]
  end f;
  begin
    integer i;
    for i := 1 step 1 until 5 do
      begin outinteger(1, f(i)); outstring(1, "\n") end
  end
end.
