begin
  integer i, j;
  real procedure summ(lo, hi, idx, f);
    value lo, hi; integer lo, hi, idx; real f;
    begin real s;
      s := 0.0;
      for idx := lo step 1 until hi do
        s := s + f;
      summ := s
    end;
  real s1, s2, s3, s4;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  s1 := summ(1, 10, i, i*i);
  s2 := summ(1, 100, i, 1.0/i);
  s3 := summ(1, 3, i, summ(1, 4, j, a[i,j]*b[j,i]));
  s4 := summ(1, 50, i, 1.0/(i*(i+1)));
  outreal(1, s1); outstring(1, "\n");
  outreal(1, s2); outstring(1, "\n");
  outreal(1, s3); outstring(1, "\n");
  outreal(1, s4); outstring(1, "\n");
end
