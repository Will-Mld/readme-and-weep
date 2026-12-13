begin
  real procedure S(L, U, f);
  begin
    real sum;
    sum := 0;
    for k := L step 1 until U do sum := sum + f;
    S := sum;
  end;
  integer r1;
  r1 := S(1,10, k*k);
  outinteger(1, r1);
  outstring(1, "\n");
end
