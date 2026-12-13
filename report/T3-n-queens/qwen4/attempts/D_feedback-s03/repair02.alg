begin
    integer array col[1:10];
    integer total, nn;

    procedure search(row, lim);
        value row, lim;
        integer row, lim;
        begin
            integer c, r;
            Boolean free;
            if row > lim then
                total := total + 1
            else
            begin
                for c := 1 step 1 until lim do
                begin
                    free := true;
                    for r := 1 step 1 until row - 1 do
                        if (col[r] = c) | (iabs(col[r] - c) = row - r) then
                            free := false;
                    if free then
                    begin
                        col[row] := c;
                        search(row + 1, lim)
                    end
                end
            end
        end;

    for nn := 1 step 1 until 10 do
    begin
        total := 0;
        search(1, nn);
        outinteger(1, nn);
        outinteger(1, total);
        outstring(1, "\n")
    end
end
