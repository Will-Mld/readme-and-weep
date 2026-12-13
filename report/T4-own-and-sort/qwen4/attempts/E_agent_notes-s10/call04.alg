begin
  boolean procedure or2(p, q);
    value p, q; boolean p, q;
    or2 := p | q;
  if or2(true, false) then outstring(1, "ok|") else outstring(1, "bad|");
  outstring(1, "\n")
end.
