begin
  real procedure summ(term, lo, hi, v);
    real term; integer lo, hi, v;
    begin
      real s, one;
      one := 1;
      s := 0;
      for v := lo step 1 until hi do s := s + term;
      summ := s
    end;

  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer i, j, k, ext;
  real one;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      b[j, i] := j - i;

  one := 1;
  outreal(1, summ(k*k, 1, 10, k));
  outstring(1, "\n");
  outreal(1, summ(one/k, 1, 100, k));
  outstring(1, "\n");
  outreal(1, summ(summ(a[ext, k]*b[k, ext], 1, 4, k), 1, 3, ext));
  outstring(1, "\n");
  outreal(1, summ(one/(k*(k+1)), 1, 50, k));
  outstring(1, "\n")
end
