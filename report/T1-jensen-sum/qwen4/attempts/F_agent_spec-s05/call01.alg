begin
  integer i, j;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure total(lo, hi, v, f);
  value lo, hi;
  integer lo, hi, v; real f;
  begin
    real s;
    s := 0;
    for v := lo step 1 until hi do s := s + f;
    total := s
  end total;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  outreal(1, total(1, 10, i, i*i)); outstring(1, "\n");
  outreal(1, total(1, 100, i, 1/i)); outstring(1, "\n");
  outreal(1, total(1, 3, i, total(1, 4, j, a[i,j]*b[j,i]))); outstring(1, "\n");
  outreal(1, total(1, 50, i, 1/(i*(i+1)))); outstring(1, "\n")
end
