begin
  integer i, j;
  integer ki, kj, kn;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  begin comment the single general purpose summation procedure:
                 v is the summation index (by name, so every nesting
                 level may use its own index variable) and f is the
                 summand expression (by name) ; end comment;

  real procedure summation(lo, hi, v, f);
    value lo, hi;
    integer lo, hi, v;
    real f;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do
        s := s + f;
      summation := s
    end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin
        a[i, j] := i + j;
        b[j, i] := j - i
      end;

  outinteger(1, entier(summation(1, 10, ki, ki*ki)));
  outstring(1, "\n");
  outreal(1, summation(1, 100, ki, 1.0 / ki));
  outstring(1, "\n");
  outinteger(1, entier(summation(1, 3, ki, summation(1, 4, kj, a[ki, kj]*b[kj, ki]))));
  outstring(1, "\n");
  outreal(1, summation(1, 50, kn, 1.0 / (kn*(kn+1))));
  outstring(1, "\n")
end
