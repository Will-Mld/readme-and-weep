begin
  real procedure sumproc(lo, hi, f);
    integer lo, hi; real procedure f;
    begin
      real acc; integer k;
      acc := 0;
      for k := lo step 1 until hi do
        acc := acc + f(k);
      sumproc := acc
    end;

  integer procedure termsq(k); value k; integer k;
    termsq := k * k;

  real procedure termrecip(k); value k; integer k;
    termrecip := 1.0 / k;

  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  integer procedure termij(jj); value jj; integer jj;
    termij := a[i, jj] * b[jj, i];

  real procedure termouter(k); value k; integer k;
    begin
      i := k;
      termouter := sumproc(1, 4, termij)
    end;

  real procedure termt4(k); value k; integer k;
    termt4 := 1.0 / (k * (k + 1));

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i, j] := i + j;
  for i := 1 step 1 until 4 do
    for j := 1 step 1 until 3 do b[i, j] := i - j;

  outreal(1, sumproc(1, 10, termsq));
  outstring(1, "\n");
  outreal(1, sumproc(1, 100, termrecip));
  outstring(1, "\n");
  outreal(1, sumproc(1, 3, termouter));
  outstring(1, "\n");
  outreal(1, sumproc(1, 50, termt4));
  outstring(1, "\n");
end
