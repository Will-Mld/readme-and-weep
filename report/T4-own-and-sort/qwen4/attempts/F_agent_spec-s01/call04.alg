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
  k := random(true); outinteger(1, k); outstring(1, "\n");
  k := random(false); outinteger(1, k); outstring(1, "\n");
  k := random(false); outinteger(1, k); outstring(1, "\n");
  outinteger(1, random(false)); outstring(1, "\n")
end
