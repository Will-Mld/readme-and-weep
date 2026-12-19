begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        Boolean array column[1:n], up[2:2*n], down[1-n:n-1];
        integer i, count;

        procedure place(row);
            value row;
            integer row;
        begin
            integer col;
            if row > n then
                count := count + 1
            else
                for col := 1 step 1 until n do
                begin
                    if !column[col] & !up[row+col] & !down[row-col] then
                    begin
                        column[col] := true;
                        up[row+col] := true;
                        down[row-col] := true;
                        place(row+1);
                        column[col] := false;
                        up[row+col] := false;
                        down[row-col] := false
                    end
                end
        end place;

        for i := 1 step 1 until n do column[i] := false;
        for i := 2 step 1 until 2*n do up[i] := false;
        for i := 1-n step 1 until n-1 do down[i] := false;
        count := 0;
        place(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n")
    end
end
