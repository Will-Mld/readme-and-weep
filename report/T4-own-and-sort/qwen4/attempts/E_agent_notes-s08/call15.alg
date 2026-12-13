begin
  integer s, i;
  s := 982314655;
  outinteger(1, entier(s / 65536)); outstring(1, "\n");
  s := 1;
  for i := 1 step 1 until 5 do
    begin
      s := 25173 * s + 13849;
      s := s - 65536 * entier(s / 65536);
      outinteger(1, s); outstring(1, "\n")
    end
end.
