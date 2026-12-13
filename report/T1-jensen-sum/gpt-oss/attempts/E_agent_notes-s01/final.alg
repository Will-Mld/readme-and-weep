begin
  /* --------------------------------------------------------------------
     A general‑purpose summation procedure.
     -------------------------------------------------------------------- */
  procedure sum ( lower, upper : integer; f : procedure ) ;
  begin
    integer i;
    i := lower;
    while i <= upper do
      begin
        f;                /* evaluate the summand for the current i   */
        i := i + 1;
      end;
  end;

  /* --------------------------------------------------------------------
     Auxiliary procedures to be passed to sum.
     -------------------------------------------------------------------- */

  /* 1. Summand i*i ----------------------------------------------- */
  procedure square ( i : integer ) ;
  begin
    outinteger(1, i * i);
  end;

  /* 2. Summand 1/k ----------------------------------------------- */
  procedure reciprocal ( k : integer ) ;
  begin
    outreal(1, 1.0 / k);
  end;

  /* 3. Summand a[i,j] * b[j,i] ----------------------------------- */
  integer a[1:3, 1:4];
  integer b[1:4, 1:3];

  procedure prod ( i : integer ) ;
  begin
    integer j;
    j := 1;
    while j <= 4 do
      begin
        outinteger(1, a[i, j] * b[j, i]);
        j := j + 1;
      end;
  end;

  /* 4. Summand 1/(n*(n+1)) -------------------------------------- */
  procedure unit_fraction ( n : integer ) ;
  begin
    outreal(1, 1.0 / (n * (n + 1)));
  end;

  /* --------------------------------------------------------------------
     Compute and print the four results.
     -------------------------------------------------------------------- */

  /* 1. sum i*i for i = 1..10  */
  sum ( 1, 10, square );

  /* 2. sum 1/k for k = 1..100  */
  sum ( 1, 100, reciprocal );

  /* 3. double sum a[i,j]*b[j,i] with nested calls */
  sum ( 1, 3,
        procedure ( i : integer ) ;
        begin
          sum ( 1, 4, prod );
        end );
  /* 4. sum 1/(n*(n+1)) for n = 1..50 */
  sum ( 1, 50, unit_fraction );

  /* End of program */
end.
