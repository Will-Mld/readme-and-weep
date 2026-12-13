begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := 2; random := rndstate end;
integer kk;
outstring(1, "ok\n")
end
