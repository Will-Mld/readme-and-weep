begin
  real result;
  real total;
  integer i;
  integer j;
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  procedure sum(lo, hi, f);
    begin
      result := 0;
      for x := lo step 1 until hi do
        result := result + f;
    end
  end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
    end
  end;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;
    end
  end;
  sum(1,10, x*x);
  outreal(1, result);
  sum(1,100, 1/x);
  outreal(1, result);
  total := 0;
  for i := 1 step 1 until 3 do
    begin
      sum(1,4, a[i,x] * b[x,i]);
      total := total + result;
    end
  end;
  outreal(1, total);
  sum(1,50, 1/(x*(x+1)));
  outreal(1, result);
  stop;
end
