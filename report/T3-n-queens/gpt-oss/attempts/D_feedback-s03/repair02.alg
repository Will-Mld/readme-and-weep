begin
    integer i;
    integer count;

    procedure solve(n; count); value n, count; integer n; integer count;
    begin
        integer array board[1:n];

        procedure conflict(row; col; ok); value row, col; integer row; integer col; Boolean ok;
        begin
            integer r;
            ok := false;
            for r := 1 step 1 until row-1 do
                begin
                    if board[r] = col then
                        ok := true
                    else
                        if (board[r]-col)*(board[r]-col) = (row-r)*(row-r) then
                            ok := true
                        ;
                end
            ;
        end;

        procedure backtrack(row); value row; integer row;
        begin
            if row > n then
                count := count + 1
            else
                begin
                    integer col;
                    Boolean ok;
                    for col := 1 step 1 until n do
                        begin
                            conflict(row; col; ok);
                            if !ok then
                                begin
                                    board[row] := col;
                                    backtrack(row+1);
                                end
                            ;
                        end
                    ;
                end
            ;
        end;

        begin
            backtrack(1);
        end
    end;

    for i := 1 step 1 until 10 do
        begin
            count := 0;
            solve(i; count);
            outinteger(1, i);
            outinteger(1, count);
            outstring(1, "\n");
        end
    ;
end.
