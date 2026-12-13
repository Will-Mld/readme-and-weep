begin
  integer procedure A(k);
    integer k;
    begin
      A := k
    end
  end A;
  begin
    outinteger(1, A(7));
    outstring(1, "\n")
  end
end
