begin
    Boolean colUsed[1:10];
    Boolean diagA[0:18];
    Boolean diagB[0:20];
    integer n, count, r, c, i;
    count := 0;
    procedure place;
        if r > n then count := count + 1
        else
            for c := 1 to n do
                if !colUsed[c] ∧ !diagA[r-c+n-1] ∧ !diagB[r+c] then begin
                    colUsed[c] := true;
                    diagA[r-c+n-1] := true;
                    diagB[r+c] := true;
                    r := r + 1;
                    place();
                    r := r - 1;
                    colUsed[c] := false;
                    diagA[r-c+n-1] := false;
                    diagB[r+c] := false;
                end;
            end
    end place;
    for n := 1 to 10 do
        for i := 1 to 10 do colUsed[i] := false;
        for i := 0 to 18 do diagA[i] := false;
        for i := 0 to 20 do diagB[i] := false;
        count := 0;
        r := 1;
        place();
        outinteger(1, n);
        outinteger(1, count)
end
