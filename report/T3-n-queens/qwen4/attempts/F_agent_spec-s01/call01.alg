begin
  integer array col[1:10], diag[0:20], anti[0:20];
  integer procedure cnt(k, n);
    integer k, n;
    begin
      integer total, i;
      if k > n then
        cnt := 1
      else
        begin
          total := 0;
          for i := 1 step 1 until n do
            if col[i] = 0 & diag[k-i+11] = 0 & anti[k+i] = 0 then
              begin
                col[i] := 1;
                diag[k-i+11] := 1;
                anti[k+i] := 1;
                total := total + cnt(k+1, n);
                col[i] := 0;
                diag[k-i+11] := 0;
                anti[k+i] := 0
              end;
          cnt := total
        end
    end;
  integer n, i;
  for n := 1 step 1 until 10 do
    begin
      for i := 1 step 1 until 10 do col[i] := 0;
      for i := 0 step 1 until 20 do
        begin diag[i] := 0; anti[i] := 0 end;
      outinteger(1, n);
      outinteger(1, cnt(1, n));
      outstring(1, "\n")
    end
end
