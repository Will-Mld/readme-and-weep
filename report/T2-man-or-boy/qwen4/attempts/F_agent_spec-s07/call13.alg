begin
integer array M[1:3000,1:5], SA[1:3000,1:5], ID[1:3000,1:5], KV[1:3000];
integer actctr;
integer procedure Eval(X, i); value X, i; integer X, i;
begin
  integer s, ii;
  s := SA[X,i]; ii := ID[X,i];
  Eval := M[X,i];
  if ii = 1 then Eval := Eval(s, 2)
  else if ii >= 2 then Eval := Eval(s, ii)
  else if ii = 0 then Eval := Bval(s)
end;
integer procedure Bval(s); value s; integer s;
begin
  integer X, i;
  actctr := actctr + 1;
  if actctr >= 2990 then fault("frames exceeded: ", actctr);
  X := actctr;
  KV[X] := KV[s] - 1;
  for i:=1 step 1 until 5 do
    begin SA[X,i] := s; ID[X,i] := i-1 end;
  Bval := Avalue(X)
end;
integer procedure Avalue(X); value X; integer X;
Avalue := if KV[X] <= 0 then Eval(X,4) + Eval(X,5) else Bval(X);
actctr := 0;
begin
  integer i, j;
  integer array c[1:5];
  c[1]:=2; c[2]:=-3; c[3]:=1; c[4]:=-1; c[5]:=4;
  for i:=0 step 1 until 10 do
    begin
      actctr := 1;
      KV[1] := i;
      for j:=1 step 1 until 5 do M[1,j] := c[j];
      outinteger(1, Avalue(1)); outstring(1, "\n")
    end
end
end
