algol
begin
    integer n, count, row, col, i;
    array[1:10] of integer queen;

    procedure solve(row, n, count);
        integer row, n, count;
        value row, n;
        var count;
        integer i, col, safe;
    begin
        if row > n then
            count := count + 1
        else
            begin
                for col := 1 step 1 until n do
                begin
                    safe := 1;
                    for i := 1 step 1 until row-1 do
                    begin
                        if queen[i] = col \| iabs(queen[i] - col) = row - i then
                            safe := 0
                        fi;
                    end;
                    od
                    if safe = 1 then
                    begin
                        queen[row] := col;
                        solve(row+1, n, count);
                    end
                    fi;
                end;
                od
            end
        fi;
    end;

    for n := 1 step 1 until 10 do
    begin
        count := 0;
        solve(1, n, count);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n");
    end;
    od
end.
