begin
  integer array col(0:10), diag(0:20), anti(0:20);
  integer n, total;
  procedure place(r); value r; integer r;
    begin
      integer c;
      if r > n then
        total := total + 1
      else
        begin
          for c := 1 step 1 until n do
            if col[c] = 0 & diag[r + c] = 0 & anti[r - c + n] = 0 then
              begin
                col[c] := 1;
                diag[r + c] := 1;
                anti[r - c + n] := 1;
                place(r + 1);
                col[c] := 0;
                diag[r + c] := 0;
                anti[r - c + n] := 0
              end
        end
    end;
  for n := 1 step 1 until 10 do
    begin
      total := 0;
      place(1);
      outinteger(1, n);
      outinteger(1, total);
      outstring(1, "\n")
    end
end
