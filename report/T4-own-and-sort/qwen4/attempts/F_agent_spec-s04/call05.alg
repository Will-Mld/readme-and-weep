integer procedure random(restart);
  Boolean restart;
begin
  integer s;
  s := 1;
  random := (25173 * s + 13849) % 65536
end random;

begin
  integer i, x;
  for i := 1 step 1 until 5 do
    begin x := random(false); outinteger(1, x); outstring(1, "\n") end
end.
