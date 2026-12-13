begin
  integer index, i_outer;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real sum_result;

  realprocedure sum (lower, upper; term)
    integer lower, upper;
    realprocedure term;
    real sum;
    integer i;
    sum := 0.0;
    for i := lower step 1 until upper do
      index := i;
      sum := sum + term;
    end;
    sum := sum;
  end;
  ;

  realprocedure term1
    term1 := index * index + 0.0;
  end;
  ;

  realprocedure term2
    term2 := 1.0 / index;
  end;
  ;

  realprocedure term4
    term4 := 1.0 / (index * (index + 1));
  end;
  ;

  realprocedure sum_j
    sum_j := a[i_outer, index] * b[index, i_outer] + 0.0;
  end;
  ;

  realprocedure sum_i
    i_outer := index;
    sum_i := sum(1, 4, sum_j);
  end;
  ;

  for i_outer := 1 step 1 until 3 do
    for index := 1 step 1 until 4 do
      a[i_outer, index] := i_outer + index;
      b[index, i_outer] := index - i_outer;
    end;
  end;

  sum_result := sum(1, 10, term1);
  outreal(1, sum_result);
  outstring(1, "\n");

  sum_result := sum(1, 100, term2);
  outreal(1, sum_result);
  outstring(1, "\n");

  sum_result := sum(1, 3, sum_i);
  outreal(1, sum_result);
  outstring(1, "\n");

  sum_result := sum(1, 50, term4);
  outreal(1, sum_result);
  outstring(1, "\n");
end
