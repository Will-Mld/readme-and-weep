begin
    integer n, count;

    begin
        Boolean array column[1:10];
        Boolean array diagup[2:20];
        Boolean array diagdown[-9:9];
        integer i;

        procedure place(row, size);
            value row, size;
            integer row, size;
        begin
            integer c;
            if row > size then
                count := count + 1
            else
                for c := 1 step 1 until size do
                begin
                    if !column[c] & !diagup[row + c] & !diagdown[row - c] then
                    begin
                        column[c] := true;
                        diagup[row + c] := true;
                        diagdown[row - c] := true;
                        place(row + 1, size);
                        column[c] := false;
                        diagup[row + c] := false;
                        diagdown[row - c] := false
                    end
                end
        end place;

        for i := 1 step 1 until 10 do column[i] := false;
        for i := 2 step 1 until 20 do diagup[i] := false;
        for i := -9 step 1 until 9 do diagdown[i] := false;

        for n := 1 step 1 until 10 do
        begin
            count := 0;
            place(1, n);
            outinteger(1, n);
            outinteger(1, count);
            outstring(1, "\n")
        end
    end
end
