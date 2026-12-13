begin integer x, y;
  x:=3; y:=5;
  outinteger(1, if x < y then 1 else 0); outstring(1, "\n");
  outinteger(1, if x % 100 < y % 100 then 1 else 0); outstring(1, "\n");
  outinteger(1, if (x % 100) < (y % 100) then 1 else 0); outstring(1, "\n");
  outinteger(1, if (x % 100) = (y % 100) then 1 else 0); outstring(1, "\n");
  outinteger(1, if (x % 100) < (y % 100) | (x % 100) = (y % 100) then 1 else 0); outstring(1, "\n");
  outinteger(1, if (x % 100) < (y % 100) & y > x then 1 else 0); outstring(1, "\n")
end
