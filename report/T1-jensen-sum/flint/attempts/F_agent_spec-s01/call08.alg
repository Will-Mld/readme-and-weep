begin
  procedure SUM(L, U, f);
  value L, U;
  begin
    integer i;
    real s;
    s := 0;
    for i := L step 1 until U do s := s + f;
    SUM := s;
  end;
  real res;
  res := SUM(1, 10, i*i);
  outreal(1, res);
  outstring(1, "\n");
end
