begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    s := (25173 * s + 13849) % 65536;
    random := s
  end random;
  integer i;
  for i := 1 step 1 until 5 do outinteger(1, random(false))
end
