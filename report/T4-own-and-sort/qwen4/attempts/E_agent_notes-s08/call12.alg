begin
  integer s, i;
  s := 1;
  for i := 1 step 1 until 5 do
    begin
      s := 25173 * s + 13849;
      s := s - 65536 * (s / 65536);
      outinteger(1, s); outstring(1, "\n")
    end
end.
