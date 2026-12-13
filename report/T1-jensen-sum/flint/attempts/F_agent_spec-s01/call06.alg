begin
  integer k;
  real procedure SUM(L, U, i, f);
  value L, U;
  integer L, U, i;
  real f;
  begin
    real r;
    r := 0;
    for i := L step 1 until U do r := r + f;
    SUM := r;
  end;
  real res;
  res := SUM(1, 10, k, k*k);
  outinteger(1, res);
  outchar(1, "\n", 0);
end
