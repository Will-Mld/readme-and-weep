begin
    integer n;
    integer solutions;
    integer array positions[1:10];

    procedure countSolutions(boardSize, col);
        value boardSize, col;
        integer boardSize, col;
    begin
        integer i, j;
        Boolean safe;
        if col > boardSize then
            begin
                solutions := solutions + 1
            end
        else
            begin
                for i := 1 step 1 until boardSize do
                    begin
                        positions[col] := i;
                        safe := true;
                        for j := 1 step 1 until col-1 do
                            begin
                                if (positions[j] = positions[col]) |
                                   (positions[j] - positions[col] = j - col) |
                                   (positions[j] - positions[col] = col - j) then
                                    safe := false
                            end;
                        if safe then
                            countSolutions(boardSize, col + 1)
                    end
            end
    end;

    for n := 1 step 1 until 10 do
        begin
            solutions := 0;
            countSolutions(n, 1);
            outinteger(1, n);
            outinteger(1, solutions);
            outstring(1, "\n")
        end
end
