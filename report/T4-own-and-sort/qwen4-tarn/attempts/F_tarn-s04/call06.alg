begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
integer kk;
array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
outstring(1, "\n")
end
