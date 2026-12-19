begin
    integer n, i, count;
    Boolean array column[1:10], rising[2:20], falling[-9:9];

    procedure place(row);
        value row;
        integer row;
    begin
        integer col;
        if row > n then
            count := count + 1
        else
        begin
            for col := 1 step 1 until n do
            begin
                if !column[col] & !rising[row + col] & !falling[row - col] then
                begin
                    column[col] := true;
                    rising[row + col] := true;
                    falling[row - col] := true;
                    place(row + 1);
                    column[col] := false;
                    rising[row + col] := false;
                    falling[row - col] := false
                end
            end
        end
    end place;

    for i := 1 step 1 until 10 do column[i] := false;
    for i := 2 step 1 until 20 do rising[i] := false;
    for i := -9 step 1 until 9 do falling[i] := false;

    for n := 1 step 1 until 10 do
    begin
        count := 0;
        place(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n")
    end
end
