begin
integer procedure random(restart);
value restart; Boolean restart;
begin
  own integer state;
  if restart then
    begin state := 1; random := 1 end
  else
    begin state := (25173 * state + 13849) % 65536; random := state end
end random;
begin
  integer i;
  random(true);
  for i := 1 step 1 until 10 do
    begin outinteger(1, random(false)); outstring(1, "\n") end;
  outinteger(1, 13849 % 65536); outstring(1, "\n");
  outinteger(1, (25173 * 1 + 13849) % 65536); outstring(1, "\n")
end
end
