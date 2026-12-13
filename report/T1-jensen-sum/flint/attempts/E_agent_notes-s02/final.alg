begin
  integer a(1:3, 1:4);
  integer b(1:4, 1:3);
  integer L, U, mode;
  integer i, j, k, n;
  integer s1, s2, s3, s4;
  real r1, r2, r4;
  integer innerSum(1:3);
  integer result;

  # Fill arrays a and b
  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i,j] := i + j;
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j,i] := j - i;

  # General summation procedure
  procedure Sum;
    integer s, idx;
    s := 0;
    for idx := L to U do begin
      if mode = 1 then
        s := s + idx * idx;
      else if mode = 2 then
        s := s + 1 / idx;
      else if mode = 3 then
        s := s + innerSum[idx];
      else if mode = 4 then
        s := s + 1 / (idx * (idx + 1));
    end;
    result := s;
  end;

  # 1. sum of i*i for i=1..10
  L := 1; U := 10; mode := 1;
  Sum;
  s1 := result;

  # 2. sum of 1/k for k=1..100 (real)
  L := 1; U := 100; mode := 2;
  Sum;
  r2 := 0;
  # recompute as real (Sum uses integer arithmetic, so we compute separately)
  r2 := 0;
  for k := 1 to 100 do r2 := r2 + 1 / k;

  # 3. double sum: first compute inner sums for each i (sum over j of a[i,j]*b[j,i])
  for i := 1 to 3 do
    s3 := 0;
    for j := 1 to 4 do
      s3 := s3 + a[i,j] * b[j,i];
    innerSum[i] := s3;
  # outer sum over i of innerSum[i]
  L := 1; U := 3; mode := 3;
  Sum;
  s3 := result;

  # 4. sum of 1/(n*(n+1)) for n=1..50 (real)
  r4 := 0;
  for n := 1 to 50 do r4 := r4 + 1 / (n * (n + 1));

  # Print results in order
  outinteger(1, s1);
  outreal(1, r2);
  outinteger(1, s3);
  outreal(1, r4);
  outterminator(1);
  stop;
end.
