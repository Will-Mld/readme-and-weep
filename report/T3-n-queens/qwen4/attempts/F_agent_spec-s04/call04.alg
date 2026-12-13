begin
    Boolean array col[1:10], d1[1:20], d2[1:20];
    integer procedure place(row, n);
        integer row, n;
    begin
        place := 0;
        if row > n then
            place := 1
        else
        begin
            integer c, s, t;
            for c := 1 step 1 until n do
            begin
                s := row + c;
                t := row - c + 10;
                if !col[c] & !d1[s] & !d2[t] then
                begin
                    col[c] := true;
                    d1[s] := true;
                    d2[t] := true;
                    place := place + place(row + 1, n);
                    col[c] := false;
                    d1[s] := false;
                    d2[t] := false
                end
            end
        end
    end place;
    integer n, i;
    for i := 1 step 1 until 10 do
    begin
        col[i] := false;
        d1[i] := false;
        d2[i] := false
    end;
    for n := 1 step 1 until 10 do
    begin
        outinteger(1, n);
        outinteger(1, place(1, n));
        outstring(1, "\n")
    end
end
