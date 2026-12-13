begin
  Boolean a, b;
  a := false; b := false;
  outinteger(1, if !a & !b then 1 else 0);
  outstring(1, " (expect 1)\n");
  a := true; b := false;
  outinteger(1, if !a & !b then 1 else 0);
  outstring(1, " (expect 0)\n");
  outinteger(1, if !a & b then 1 else 0);
  outstring(1, " (expect 0)\n");
  a := true;
  outinteger(1, if !a then 1 else 0);
  outstring(1, " (expect 0)\n")
end
