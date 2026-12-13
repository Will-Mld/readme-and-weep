begin
  integer procedure random(restart);
  value restart; Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin state := (25173 * state + 13849) mod 65536; random := state end
  end random;
  outinteger(1, random(true));
  outinteger(1, random(false));
  outstring(1, "\n")
end.
