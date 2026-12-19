begin
  integer i, j, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
    comment Jensen's device: k and term are called by name;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do s := s + term;
    sum := s
  end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i*i);
  outinteger(1, r);
  outstring(1, "\n");
  outreal(1, sum(i, 1, 100, 1/i));
  outstring(1, "\n");
  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r);
  outstring(1, "\n");
  outreal(1, sum(i, 1, 50, 1/(i*(i+1))));
  outstring(1, "\n")
end
