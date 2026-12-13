begin
  procedure sum(low, high, f, result);
    integer low, high;
    procedure f(integer); real f;
    real result;
  begin
    integer i;
    real total;
    total := 0.0;
    for i := low step 1 until high do
      total := total + f(i);
    result := total;
  end;

  procedure f1(i);
    integer i;
    real f1;
  begin
    f1 := i*i;
  end;

  procedure f2(k);
    integer k;
    real f2;
  begin
    f2 := 1.0/k;
  end;

  own integer a[1:3,1:4];
  own integer b[1:4,1:3];

  integer i,j;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  procedure f3(i);
    integer i;
    real f3;
    real inner_total;
  begin
    procedure inner_sum(j);
      integer j;
      real inner_sum;
    begin
      inner_sum := a[i,j]*b[j,i];
    end;
    sum(1,4, inner_sum, inner_total);
    f3 := inner_total;
  end;

  procedure f4(n);
    integer n;
    real f4;
  begin
    f4 := 1.0/(n*(n+1));
  end;

  real total1, total2, total3, total4;

  sum(1,10, f1, total1);
  outreal(1, total1);
  outstring(1, "\n");

  sum(1,100, f2, total2);
  outreal(1, total2);
  outstring(1, "\n");

  sum(1,3, f3, total3);
  outreal(1, total3);
  outstring(1, "\n");

  sum(1,50, f4, total4);
  outreal(1, total4);
  outstring(1, "\n");

  stop
end.
