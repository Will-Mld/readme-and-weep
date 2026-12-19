begin
    integer n, k, count;
    Boolean array col[1:10], up[2:20], down[-9:9];

    procedure place(row);
        value row;
        integer row;
    begin
        integer c;
        if row > n then
            count := count + 1
        else
            for c := 1 step 1 until n do
                if !col[c] & !up[row + c] & !down[row - c] then
                begin
                    col[c] := true;
                    up[row + c] := true;
                    down[row - c] := true;
                    place(row + 1);
                    col[c] := false;
                    up[row + c] := false;
                    down[row - c] := false
                end
    end place;

    for k := 1 step 1 until 10 do col[k] := false;
    for k := 2 step 1 until 20 do up[k] := false;
    for k := -9 step 1 until 9 do down[k] := false;

    for n := 1 step 1 until 10 do
    begin
        count := 0;
        place(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n")
    end
end
