begin
integer procedure random(restart);
  Boolean restart;
  own integer rndstate;
  rndstate := 1;
  random := rndstate;
integer kk;
outstring(1, "ok\n")
end
