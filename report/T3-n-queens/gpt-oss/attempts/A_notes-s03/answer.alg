begin
    integer n;
    procedure solve(n: integer);
        integer solutions, i;
        integer column_used[1..10];
        integer diag1_used[1..20];
        integer diag2_used[1..19];
        procedure place(row: integer);
            integer c;
        begin
            if row > n then
                solutions := solutions + 1;
            else
                begin
                    for c := 1 until n do
                        if (column_used[c] = 0) and (diag1_used[row + c] = 0) and (diag2_used[row - c + n] = 0) then
                        begin
                            column_used[c] := 1;
                            diag1_used[row + c] := 1;
                            diag2_used[row - c + n] := 1;
                            place(row + 1);
                            column_used[c] := 0;
                            diag1_used[row + c] := 0;
                            diag2_used[row - c + n] := 0
                        end
                end
            fi
        end;
        for i := 1 until 20 do diag1_used[i] := 0;
        for i := 1 until 19 do diag2_used[i] := 0;
        for i := 1 until 10 do column_used[i] := 0;
        solutions := 0;
        place(1);
        outinteger(1, n); outinteger(1, solutions); outstring(1, "\n")
    end;
    begin
        for n := 1 until 10 do
            solve(n)
    end
end
