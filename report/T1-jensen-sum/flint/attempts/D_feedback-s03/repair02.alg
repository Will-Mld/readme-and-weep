begin
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k;
  real r1, r2, r3, r4;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  real procedure Sum(L, U, P);
  L, U: integer; P: procedure;
  begin
    integer k;
    real total;
    total := 0;
    for k := L step 1 until U do total := total + P(k);
    Sum := total;
  end;

  real procedure S1(i);
  i: integer;
  S1 := i * i;

  real procedure S2(k);
  k: integer;
  S2 := 1 / k;

  real procedure S4(n);
  n: integer;
  S4 := 1 / (n * (n + 1));

  real procedure InnerTerm(j);
  j: integer;
  InnerTerm := a[i,j] * b[j,i];

  r1 := Sum(1, 10, S1);
  r2 := Sum(1, 100, S2);
  r3 := 0;
  for i := 1 step 1 until 3 do
    r3 := r3 + Sum(1, 4, InnerTerm);
  r4 := Sum(1, 50, S4);

  outreal(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outreal(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n");
end
