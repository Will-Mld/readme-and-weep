begin
  integer procedure random(restart);
  Boolean restart;
  begin
    own integer st;
    if restart then
      begin st := 1; random := 1 end
    else
      begin st := (25173 * st + 13849) % 65536; random := st end
  end random;
  integer k;
  k := random(true);
  for k := 1 step 1 until 10 do
    begin outinteger(1, random(false)); outstring(1, "\n") end
end
