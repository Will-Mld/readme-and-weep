begin
    integer n, count, i;
    integer array queen[1:10];

    procedure isSafe(col, row);
        Boolean isSafe;
        integer i;
        isSafe := true;
        for i := 1 step 1 until row-1 do
            if queen[i] = col | abs(queen[i] - col) = row - i then
                isSafe := false
            end
        end
    end isSafe;

    procedure solve(row);
        integer row;
        integer col;
        if row > n then
            count := count + 1
        else
            for col := 1 step 1 until n do
                if isSafe(col, row) then
                    queen[row] := col
                    solve(row + 1)
                end
            end
        end
    end solve;

    for n := 1 step 1 until 10 do
        count := 0;
        solve(1);
        outinteger(1, n); outstring(1, " ")
        outinteger(1, count); outstring(1, "\n")
    end
end
