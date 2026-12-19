begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        integer count, i;
        Boolean array col[1:n], diag1[2:2*n], diag2[1-n:n-1];

        procedure place(row);
            value row;
            integer row;
        begin
            integer c;
            if row > n then
                count := count + 1
            else
                for c := 1 step 1 until n do
                    if !col[c] & !diag1[row+c] & !diag2[row-c] then
                    begin
                        col[c] := diag1[row+c] := diag2[row-c] := true;
                        place(row + 1);
                        col[c] := diag1[row+c] := diag2[row-c] := false
                    end
        end place;

        for i := 1 step 1 until n do col[i] := false;
        for i := 2 step 1 until 2*n do diag1[i] := false;
        for i := 1-n step 1 until n-1 do diag2[i] := false;
        count := 0;
        place(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n")
    end
end
