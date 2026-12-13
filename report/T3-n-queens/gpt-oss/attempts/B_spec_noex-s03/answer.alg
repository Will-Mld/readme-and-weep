begin
    Boolean array columnUsed[1:10];
    Boolean array diag1[1:20];
    Boolean array diag2[1:20];
    integer total;

    procedure countSolutions (n: integer; total);
        value n; integer total;
        procedure backtrack (row: integer);
            value row; integer row;
            begin
                if row > n then
                    total := total + 1;
                else
                    for col := 1 step 1 until n do
                        begin
                            if !columnUsed[col] & !diag1[row+col] & !diag2[row-col+n] then
                                begin
                                    columnUsed[col] := true;
                                    diag1[row+col] := true;
                                    diag2[row-col+n] := true;
                                    backtrack(row+1);
                                    columnUsed[col] := false;
                                    diag1[row+col] := false;
                                    diag2[row-col+n] := false;
                                end;
                        end;
            end;   -- end backtrack
        begin
            for col := 1 step 1 until 10 do columnUsed[col] := false;
            for d1 := 1 step 1 until 20 do diag1[d1] := false;
            for d2 := 1 step 1 until 20 do diag2[d2] := false;
            total := 0;
            backtrack(1);
        end;   -- end countSolutions

    for n := 1 step 1 until 10 do
        begin
            countSolutions(n, total);
            outinteger(1, n);
            outinteger(1, total);
            outstring(1, "\n");
        end;
end.
