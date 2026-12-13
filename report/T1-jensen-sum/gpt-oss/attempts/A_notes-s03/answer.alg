begin
  own integer array a[1:3,1:4];
  own integer array b[1:4,1:3];
  integer i,j;
  (* fill arrays *)
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for i := 1 step 1 until 4 do
    for j := 1 step 1 until 3 do
      b[i,j] := i - j;

  (* summation procedure *)
  procedure sum(low, high: integer; f: integer -> real; var total: real);
    integer k;
    real s;
  begin
    s := 0.0;
    for k := low step 1 until high do
      s := s + f(k);
    total := s
  end;

  (* summand procedures *)
  procedure f_i_square(i: integer) : real;
  begin
    f_i_square := real(i*i)
  end;

  procedure f_reciprocal(k: integer) : real;
  begin
    f_reciprocal := 1.0 / real(k)
  end;

  (* inner summand for double sum *)
  procedure f_inner(i: integer) : real;
    real inner_total;
    procedure f_j(j: integer) : real;
    begin
      f_j := real(a[i,j]) * real(b[j,i])
    end;
  begin
    sum(1,4,f_j,inner_total);
    f_inner := inner_total
  end;

  (* summand for fourth result *)
  procedure f_t(n: integer) : real;
  begin
    f_t := 1.0 / (real(n) * real(n+1))
  end;

  real sum_res;
  integer int_res;

  (* 1. sum i*i 1..10 *)
  sum(1,10,f_i_square,sum_res);
  int_res := integer(sum_res);
  outinteger(1,int_res);
  outstring(1,"\n");

  (* 2. sum 1/k 1..100 *)
  sum(1,100,f_reciprocal,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 3. double sum *)
  sum(1,3,f_inner,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 4. sum 1/(n*(n+1)) 1..50 *)
  sum(1,50,f_t,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  stop
end.
