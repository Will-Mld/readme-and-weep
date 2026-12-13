begin
  integer gi, gj;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];
  integer i, j, r1, r3;
  real r2, r4;
  real procedure sum(term, lo, hi);
    value lo, hi;
    real term; integer lo, hi;
    begin
      real total; integer ctr;
      total := 0;
      for ctr := lo step 1 until hi do
        begin gi := ctr; total := total + term end;
      sum := total
    end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j,i] := j - i;
  r1 := sum(gi*gi, 1, 10);
  r2 := sum(1/gi, 1, 100);
  r3 := sum(sum(a[gi,gj]*b[gj,gi], 1, 4), 1, 3);
  r4 := sum(1/(gi*(gi+1)), 1, 50);
  outinteger(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outinteger(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
end
