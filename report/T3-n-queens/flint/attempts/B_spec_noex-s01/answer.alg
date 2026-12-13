begin
  integer n, row, count, c, i;
  array colUsed[1:10];
  array diag1[1:20];
  array diag2[1:20];
  procedure search;
    begin
      if row > n then count := count + 1;
      else
        for c := 1 step 1 until n do
          begin
            if (colUsed[c]=0) & (diag1[row - c + n]=0) & (diag2[row + c]=0) then
              begin
                colUsed[c] := 1;
                diag1[row - c + n] := 1;
                diag2[row + c] := 1;
                row := row + 1;
                search;
                row := row - 1;
                colUsed[c] := 0;
                diag1[row - c + n] := 0;
                diag2[row + c] := 0;
              end
          end
    end
  for n := 1 step 1 until 10 do
    begin
      row := 1;
      count := 0;
      for i := 1 step 1 until 10 do colUsed[i] := 0;
      for i := 1 step 1 until 20 do diag1[i] := 0;
      for i := 1 step 1 until 20 do diag2[i] := 0;
      search;
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n");
    end
end
