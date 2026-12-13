begin
    integer array col(1:10), d1(0:20), d2(0:20);
    integer n, total, i;

    procedure place(row);
        value row; integer row;
    begin
        integer c;
        if row > n then
            total := total + 1
        else
            for c := 1 step 1 until n do
                if (col[c] = 0) & (d1[row + c] = 0) & (d2[10 + row - c] = 0) then
                    begin
                        col[c] := 1;
                        d1[row + c] := 1;
                        d2[10 + row - c] := 1;
                        place(row + 1);
                        col[c] := 0;
                        d1[row + c] := 0;
                        d2[10 + row - c] := 0
                    end
    end place;

    for n := 1 step 1 until 10 do
        begin
            for i := 1 step 1 until 10 do col[i] := 0;
            for i := 0 step 1 until 20 do
                begin
                    d1[i] := 0;
                    d2[i] := 0
                end;
            total := 0;
            place(1);
            outinteger(1, n);
            outinteger(1, total);
            outstring(1, "\n")
        end
end
