begin
  integer procedure A(k);
    integer k;
    A := k;
  end A;
  begin
    outinteger(1, A(7));
    outstring(1, "\n");
  end
