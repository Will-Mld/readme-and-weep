begin
    own Boolean COLUSED[1..10];
    own Boolean DIAG1USED[1..20];
    own Boolean DIAG2USED[1..20];
    own integer COUNT;
    own integer RESULTN;
    own integer I, COL, N;

    procedure resetarrays;
    begin
        for I := 1 to 10 do COLUSED[I] := false;
        for I := 1 to 20 do
        begin
            DIAG1USED[I] := false;
            DIAG2USED[I] := false;
        end;
    end;

    procedure backtrack(row, n);
        row, n : integer;
    begin
        if row > n then
            COUNT := COUNT + 1
        else
            for COL := 1 to n do
            begin
                if not COLUSED[COL] and not DIAG1USED[row - COL + 10] and not DIAG2USED[row + COL] then
                begin
                    COLUSED[COL] := true;
                    DIAG1USED[row - COL + 10] := true;
                    DIAG2USED[row + COL] := true;
                    backtrack(row + 1, n);
                    COLUSED[COL] := false;
                    DIAG1USED[row - COL + 10] := false;
                    DIAG2USED[row + COL] := false;
                end;
            end;
    end;

    procedure countn(n);
        n : integer;
    begin
        resetarrays;
        COUNT := 0;
        backtrack(1, n);
        RESULTN := COUNT;
    end;

    for N := 1 to 10 do
    begin
        countn(N);
        outinteger(1, N);
        outstring(1, " ");
        outinteger(1, RESULTN);
        outstring(1, "\n");
    end;
    stop;
end.
