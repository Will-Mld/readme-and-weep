begin
  integer index, iOuter;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real sumRes;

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
    sum_j := a[iOuter, index] * b[index, iOuter] + 0.0;
  end;
  ;

  realprocedure sum_i
    iOuter := index;
    sum_i := sum(1, 4, sum_j);
  end;
  ;

  for iOuter := 1 step 1 until 3 do
    for index := 1 step 1 until 4 do
      a[iOuter, index] := iOuter + index;
      b[index, iOuter] := index - iOuter;
    end;
  end;

  sumRes := sum(1, 10, term1);
  outreal(1, sumRes);
  outstring(1, "\n");

  sumRes := sum(1, 100, term2);
  outreal(1, sumRes);
  outstring(1, "\n");

  sumRes := sum(1, 3, sum_i);
  outreal(1, sumRes);
  outstring(1, "\n");

  sumRes := sum(1, 50, term4);
  outreal(1, sumRes);
  outstring(1, "\n");
end
