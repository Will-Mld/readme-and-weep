begin
  integer procedure rnd(r);
  Boolean r;
  begin
    own integer st;
    if r then
      begin st := 1; rnd := 1 end
    else
      begin st := (25173 * st + 13849) % 65536; rnd := st end
  end rnd;
  integer k;
  k := rnd(true); outinteger(1, k); outstring(1, "\n");
  k := rnd(false); outinteger(1, k); outstring(1, "\n");
  k := rnd(false); outinteger(1, k); outstring(1, "\n");
  k := rnd(false); outinteger(1, k); outstring(1, "\n");
  outinteger(1, (25173 * 1 + 13849) % 65536); outstring(1, "\n");
  outinteger(1, (25173 * 2 + 13849) % 65536); outstring(1, "\n")
end
