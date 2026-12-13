begin
    integer n, count;
    integer array queen[1:10];

    procedure isSafe(col, row);
        integer col, row;
        integer i;
        Boolean isSafe;
    begin
        isSafe := true;
        for i := 1 step 1 until row - 1 do
            begin
                if queen[i] = col | abs(queen[i] - col) = row - i then
                    isSafe := false
                end
            end
        end
    end isSafe

    procedure solve(row);
        integer row;
        integer col, i;
    begin
        if row > n then
            begin
                count := count + 1
            end
        else
            begin
                for col := 1 step 1 until n do
                    begin
                        if isSafe(col, row) then
                            begin
                                queen[row] := col;
                                solve(row + 1)
                            end
                    end
            end
    end solve

    for n := 1 step 1 until 10 do
        begin
            count := 0;
            solve(1);
            outinteger(1, n); outstring(1, " ");
            outinteger(1, count); outstring(1, "\n")
        end
end
