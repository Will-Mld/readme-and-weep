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
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k, n;
  real s1, s2, s3, s4;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;
  s1 := SUM(1, 10, k, k*k);
  s2 := SUM(1, 100, k, 1/k);
  s3 := SUM(1, 3, i, SUM(1, 4, j, a[i,j] * b[j,i]));
  s4 := SUM(1, 50, n, 1/(n*(n+1)));
  outinteger(1, entier(s1));
  outstring(1, "\n");
  outreal(1, s2);
  outstring(1, "\n");
  outinteger(1, entier(s3));
  outstring(1, "\n");
  outreal(1, s4);
  outstring(1, "\n");
end
