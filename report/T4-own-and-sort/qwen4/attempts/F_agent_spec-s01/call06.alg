begin
  integer procedure rnd(r);
  Boolean r;
  begin
    own integer st;
    if r then
      st := 1
    else
      st := st + 1;
    rnd := st
  end rnd;
  integer k;
  k := rnd(true); outinteger(1, k); outstring(1, "\n");
  k := rnd(false); outinteger(1, k); outstring(1, "\n");
  k := rnd(false); outinteger(1, k); outstring(1, "\n")
end
