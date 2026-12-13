begin
  integer i, j, k, n;
  integer r1, r3;
  real s2, s4;
  integer a[1:3, 1:4];
  integer b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j,i] := j - i;

  r1 := 0;
  for i := 1 step 1 until 10 do r1 := r1 + i * i;

  s2 := 0;
  for k := 1 step 1 until 100 do s2 := s2 + 1.0 / k;

  r3 := 0;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do r3 := r3 + a[i,j] * b[j,i];

  s4 := 0;
  for n := 1 step 1 until 50 do s4 := s4 + 1.0 / (n * (n + 1));

  outinteger(1, r1);
  outreal(1, s2);
  outinteger(1, r3);
  outreal(1, s4);
end
