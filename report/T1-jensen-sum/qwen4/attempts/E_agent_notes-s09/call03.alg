begin
  real procedure summ(term, lo, hi, ext);
    real term; integer lo, hi, ext;
    begin
      integer k; real s;
      s := 0;
      for k := lo step 1 until hi do s := s + term;
      summ := s
    end;

  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer i, j, k, ext;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      b[j, i] := j - i;

  outreal(1, summ(k*k, 1, 10, 0));
  outstring(1, "\n");
  outreal(1, summ(1/k, 1, 100, 0));
  outstring(1, "\n");
  outreal(1, summ(summ(a[ext, k]*b[k, ext], 1, 4, k), 1, 3, 0));
  outstring(1, "\n");
  outreal(1, summ(1/(k*(k+1)), 1, 50, 0));
  outstring(1, "\n")
end
