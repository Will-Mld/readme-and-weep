begin
integer procedure random(restart);
value restart; Boolean restart;
begin
  own integer state;
  outinteger(1, state); outstring(1, " ");
  if restart then
    begin state := 1; random := 1 end
  else
    begin integer t; t := 25173 * state + 13849; state := t - (t / 65536) * 65536; random := state end
end random;
begin
  outinteger(1, random(true)); outstring(1, "\n");
  outinteger(1, random(false)); outstring(1, "\n");
  outinteger(1, random(false)); outstring(1, "\n");
  outinteger(1, random(false)); outstring(1, "\n")
end
end
