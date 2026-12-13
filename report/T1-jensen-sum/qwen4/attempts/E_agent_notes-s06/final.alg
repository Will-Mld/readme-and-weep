begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real procedure summ(k, l, u, f);
    integer k, l, u; real f;
    begin real s;
      s := 0;
      for k := l step 1 until u do s := s + f;
      summ := s
    end;
  real s1, s2, s3, s4;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i, j] := i + j; b[j, i] := j - i end;
  s1 := summ(i, 1, 10, i*i);
  s2 := summ(j, 1, 100, 1.0/j);
  s3 := summ(i, 1, 3, summ(j, 1, 4, a[i, j] * b[j, i]));
  s4 := summ(j, 1, 50, 1.0/(j*(j+1)));
  outinteger(1, entier(s1)); outstring(1, "\n");
  outreal(1, s2); outstring(1, "\n");
  outreal(1, s3); outstring(1, "\n");
  outreal(1, s4); outstring(1, "\n")
end
