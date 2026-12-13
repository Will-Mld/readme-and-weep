begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real r1, r2, r3, r4;

  real procedure sigma(lo, hi, idx, f);
    value lo, hi;
    integer lo, hi, idx;
    real f;
    begin
      real s;
      s := 0;
      idx := lo;
      while idx <= hi do
        begin
          s := s + f;
          idx := idx + 1
        end;
      sigma := s
    end;

  comment 1: sum of i*i, i = 1..10;
  r1 := sigma(1, 10, i, (i * i));

  comment 2: sum of 1/k, k = 1..100;
  r2 := sigma(1, 100, k, (1.0 % k));

  comment 3: fill the arrays, then the double sum;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i, j] := i + j; b[j, i] := j - i end;
  r3 := sigma(1, 3, i, (sigma(1, 4, j, (a[i, j] * b[j, i]))));

  comment 4: sum of 1/(n*(n+1)), n = 1..50;
  r4 := sigma(1, 50, n, (1.0 % (n * (n + 1))));

  outreal(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outreal(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
end
