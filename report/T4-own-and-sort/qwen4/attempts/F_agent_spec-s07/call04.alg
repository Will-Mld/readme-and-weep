begin
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    if restart then
      begin s := 1; random := 1 end
    else
      begin s := (25173 * s + 13849) % 65536; random := s end
  end random;

  integer i;
  random(true);
  for i := 1 step 1 until 10 do
    begin outinteger(1, random(false)); outstring(1, "\n") end
end
