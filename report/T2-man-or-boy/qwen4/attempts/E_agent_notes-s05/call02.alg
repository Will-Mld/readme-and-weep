begin
  integer procedure Id(x);
  integer x;
  Id := x;
  integer procedure B;
  begin integer t; t := 5; B := t end;
  outinteger(1, Id(B));
  outstring(1, "\n");
  outinteger(1, B + 1);
  outstring(1, "\n")
end
