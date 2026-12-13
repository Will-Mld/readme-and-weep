begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
integer kk;
array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
end
