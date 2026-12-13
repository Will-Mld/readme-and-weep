begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    outinteger(1, s);
    s := 25173 * s + 13849;
    outinteger(1, s);
    s := s % 65536;
    outinteger(1, s);
    random := s
  end random;
  integer i;
  for i := 1 step 1 until 3 do outinteger(1, random(false))
end
