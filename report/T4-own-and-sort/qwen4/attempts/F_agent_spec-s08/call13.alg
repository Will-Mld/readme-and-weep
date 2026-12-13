Boolean procedure less(x, y); integer x, y;
less := x < y;

procedure apply(before); Boolean procedure before;
begin integer z;
  z := 3;
  outinteger(1, if before(z, 5) then 1 else 0); outstring(1, "\n")
end apply;

begin apply(less) end
