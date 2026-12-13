begin
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  integer current_i;
  integer i, j;
  real sum1, sum2, sum3, sum4, innerSum;

  procedure Sum (low, high, summand) ;
    **integer** low, high;
    **realprocedure** summand;
  begin
    real sum;
    integer i;
    sum := 0.0;
    for i := low step 1 until high do
      sum := sum + summand(i);
    Sum := sum;
  end

  procedure Square (i) ;
    **integer** i;
  begin
    Square := 1.0 * i * i;
  end

  procedure Recip (k) ;
    **integer** k;
  begin
    Recip := 1.0 / k;
  end

  procedure Reciprocal (n) ;
    **integer** n;
  begin
    Reciprocal := 1.0 / (n * (n + 1));
  end

  procedure Inner (j) ;
    **integer** j;
  begin
    Inner := 1.0 * a[current_i, j] * b[j, current_i];
  end

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  sum1 := Sum(1, 10, Square);
  sum2 := Sum(1, 100, Recip);
  sum3 := 0.0;
  for i := 1 step 1 until 3 do
  begin
    current_i := i;
    innerSum := Sum(1, 4, Inner);
    sum3 := sum3 + innerSum;
  end
  sum4 := Sum(1, 50, Reciprocal);

  outreal(1, sum1);
  outstring(1, "\n");
  outreal(1, sum2);
  outstring(1, "\n");
  outreal(1, sum3);
  outstring(1, "\n");
  outreal(1, sum4);
  outstring(1, "\n");
  stop;
end
