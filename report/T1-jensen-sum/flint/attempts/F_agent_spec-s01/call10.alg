begin
  real procedure SUM(L, U, x, f);
  value L, U;
  integer L, U, x;
  real f;
  begin
    real s;
    s := 0;
    for x := L step 1 until U do s := s + f;
    SUM := s;
  end;
  integer k;
  real res;
  res := SUM(1, 10, k, k*k);
  outreal(1, res);
  outstring(1, "\n");
end
