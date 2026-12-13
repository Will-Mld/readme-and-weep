begin
  integer k;
  procedure SUM(L, U, x, f);
  value L, U;
  integer x;
  integer f;
  begin
    integer r;
    r := 0;
    for x := L step 1 until U do r := r + f;
    SUM := r;
  end;
  integer res;
  res := SUM(1, 10, k, k*k);
  outinteger(1, res);
  outstring(1, "\n");
end
