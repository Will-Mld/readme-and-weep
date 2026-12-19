begin
  real procedure total(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
  begin
    real acc;
    acc := 0;
    index := lower;
  next:
    if index <= upper then
    begin
      acc := acc + term;
      index := index + 1;
      goto next
    end;
    total := acc
  end;

  begin
    integer i, j, k, n, r;
    real x;
    integer array a[1:3, 1:4];
    integer array b[1:4, 1:3];

    for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
      begin
        a[i,j] := i + j;
        b[j,i] := j - i
      end;

    x := total(i, 1, 10, i * i);
    r := x;
    outinteger(1, r);
    outstring(1, "\n");

    x := total(k, 1, 100, 1 / k);
    outreal(1, x);
    outstring(1, "\n");

    x := total(i, 1, 3, total(j, 1, 4, a[i,j] * b[j,i]));
    r := x;
    outinteger(1, r);
    outstring(1, "\n");

    x := total(n, 1, 50, 1 / (n * (n + 1)));
    outreal(1, x);
    outstring(1, "\n")
  end
end
