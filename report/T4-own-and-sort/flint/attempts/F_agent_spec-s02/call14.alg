begin
  integer x;
  x := 5;
  if x > 3 then x := 10;
  if !x > 3 then x := 20;
  outinteger(1, x);
end
