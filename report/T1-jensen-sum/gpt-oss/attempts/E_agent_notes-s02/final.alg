begin
  /* global variables */
  integer idx, current_outer, mode;
  real current_term, result_sum, inner_sum;
  own integer a[1:3,1:4];
  own integer b[1:4,1:3];

  /* initialize arrays */
  integer i, j;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  /* summation procedure */
  procedure sum(low, high, res);
    integer low, high;
    real res;
  begin
    real total;
    integer k;
    total := 0.0;
    for k := low step 1 until high do
      begin
        idx := k;
        if mode = 1 then
          current_term := term1(idx);
        else
          if mode = 2 then
            current_term := term2(idx);
          else
            if mode = 3 then
              current_term := term3(idx);
            else
              current_term := term4(idx);
            fi;
          fi;
        fi;
        total := total + current_term;
      end;
    res := total;
  end;

  /* summand procedures */
  procedure term1(i);
    real term1;
    integer i;
  begin
    term1 := i*i;
  end;

  procedure term2(i);
    real term2;
    integer i;
  begin
    term2 := 1.0 / i;
  end;

  procedure term3(i);
    real term3;
    integer i;
  begin
    term3 := a[current_outer, i] * b[i, current_outer];
  end;

  procedure term4(i);
    real term4;
    integer i;
  begin
    term4 := 1.0 / (i*(i+1));
  end;

  /* 1. sum i*i from 1 to 10 */
  mode := 1;
  sum(1,10, result_sum);
  outreal(1, result_sum);
  outstring(1, "\n");

  /* 2. sum 1/k from 1 to 100 */
  mode := 2;
  sum(1,100, result_sum);
  outreal(1, result_sum);
  outstring(1, "\n");

  /* 3. double sum over i=1..3, j=1..4 of a[i,j]*b[j,i] */
  result_sum := 0.0;
  for i := 1 step 1 until 3 do
    begin
      current_outer := i;
      mode := 3;
      sum(1,4, inner_sum);
      result_sum := result_sum + inner_sum;
    end;
  outreal(1, result_sum);
  outstring(1, "\n");

  /* 4. sum 1/(n*(n+1)) from 1 to 50 */
  mode := 4;
  sum(1,50, result_sum);
  outreal(1, result_sum);
  outstring(1, "\n");

  stop
end.
