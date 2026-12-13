begin
  integer k;
  procedure SUM(L, U, i, f);
  value L, U;
  integer L, U, i;
  real f;
  begin
    integer r;
    r := 0;
    for i := L step 1 until U do r := r + f;
    SUM := r;
  end;
  integer res;
  res := SUM(1, 10, k, k*k);
  outinteger(1, res);
  outstring(1, "\n");
end
