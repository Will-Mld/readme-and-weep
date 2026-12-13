begin
  integer procedure modp(x, m); integer x, m; modp := x - m * (x / m);
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    outinteger(1, s); outinteger(1, modp(13849, 65536));
    if restart then
      begin s := 1; random := 1 end
    else
      begin s := modp(25173 * s + 13849, 65536); random := s end
  end random;
  integer i;
  for i := 1 step 1 until 4 do outinteger(1, random(false))
end
