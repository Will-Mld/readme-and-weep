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

  integer i;
  integer procedure termij(j); value j; integer j;
    termij := (i + j) * (j - i);

  real procedure termouter(k); value k; integer k;
    begin
      i := k;
      termouter := sumproc(1, 4, termij)
    end;

  real procedure termt4(k); value k; integer k;
    termt4 := 1.0 / (k * (k + 1));

  outreal(1, sumproc(1, 10, termsq));
  outstring(1, "\n");
  outreal(1, sumproc(1, 100, termrecip));
  outstring(1, "\n");
  outreal(1, sumproc(1, 3, termouter));
  outstring(1, "\n");
  outreal(1, sumproc(1, 50, termt4));
  outstring(1, "\n");
end
