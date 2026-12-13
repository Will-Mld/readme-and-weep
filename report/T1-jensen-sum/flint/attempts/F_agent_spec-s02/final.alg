begin
  array a [1:3, 1:4];
  array b [1:4, 1:3];
  integer i, j, s, s1, s2, s3, s4;
  integer procedure S (lo, hi, f) ; value lo, hi; integer lo, hi;
  begin
    integer k, s;
    s := 0;
    for k := lo step 1 until hi do s := s + f(k);
    S := s
  end
  integer procedure f1 (x) ; value x; integer x;
  f1 := x*x
  real procedure f2 (x) ; value x; real x;
  f2 := 1/x
  real procedure f4 (x) ; value x; real x;
  f4 := 1/(x*(x+1))
  integer procedure f3 (j) ; value j; integer j;
  f3 := a[i,j] * b[j,i]
  for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do for i := 1 step 1 until 3 do b[j,i] := j - i;
  s1 := S(1, 10, f1);
  outinteger(1, s1);
  s2 := S(1, 100, f2);
  outreal(1, s2);
  s3 := 0;
  for i := 1 step 1 until 3 do s3 := s3 + S(1, 4, f3);
  outinteger(1, s3);
  s4 := S(1, 50, f4);
  outreal(1, s4)
end
