begin
  real procedure sumproc(lo, hi, f);
    integer lo, hi; procedure f;
    begin
      real acc; integer k;
      acc := 0;
      for k := lo step 1 until hi do
        acc := acc + f(k);
      sumproc := acc
    end;

  integer procedure term_sq(k); value k; integer k;
    term_sq := k * k;

  real procedure term_recip(k); value k; integer k;
    term_recip := 1.0 / k;

  integer i;
  integer procedure term_ij(j); value j; integer j;
    term_ij := (i + j) * (j - i);

  real procedure term_outer(k); value k; integer k;
    begin
      i := k;
      term_outer := sumproc(1, 4, term_ij)
    end;

  real procedure term_t4(k); value k; integer k;
    term_t4 := 1.0 / (k * (k + 1));

  outreal(1, sumproc(1, 10, term_sq));
  outstring(1, "\n");
  outreal(1, sumproc(1, 100, term_recip));
  outstring(1, "\n");
  outreal(1, sumproc(1, 3, term_outer));
  outstring(1, "\n");
  outreal(1, sumproc(1, 50, term_t4));
  outstring(1, "\n");
end
