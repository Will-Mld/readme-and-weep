begin
  real procedure sum(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    integer m;
    real s;
    s := 0;
    for m := lo step 1 until hi do
    begin
      k := m;
      s := s + term
    end;
    sum := s
  end sum;

  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i*i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1/k));
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
  outstring(1, "\n")
end
