begin
    integer i;
    integer count;

    procedure solve(n; count); integer n; integer count;
    begin
        integer array board[1:n];
        Boolean conflict_ok;

        procedure conflict(row; col; ok); value ok; integer row; integer col; Boolean ok;
        begin
            integer r;
            ok := false;
            for r := 1 step 1 until row-1 do
                if board[r] = col then
                    ok := true
                else
                    if abs(board[r]-col) = row-r then
                        ok := true
                    ;
            end;
        end;

        procedure backtrack(row); integer row;
        begin
            if row > n then
                count := count + 1
            else
                for col := 1 step 1 until n do
                    begin
                        conflict(row; col; conflict_ok);
                        if !conflict_ok then
                            begin
                                board[row] := col;
                                backtrack(row+1);
                            end
                        ;
                    end;
        end;

        begin
            backtrack(1);
        end;
    end;

    for i := 1 step 1 until 10 do
        begin
            solve(i; count);
            outinteger(1, i);
            outinteger(1, count);
            outstring(1, "\n");
        end
    ;
end.
