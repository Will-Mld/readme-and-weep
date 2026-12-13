begin
    own Boolean COL_USED[1..10];
    own Boolean DIAG1_USED[1..20];
    own Boolean DIAG2_USED[1..20];
    own integer COUNT;
    own integer RESULT_N;
    own integer I, COL, N;

    procedure reset_arrays;
    begin
        for I := 1 to 10 do COL_USED[I] := false;
        for I := 1 to 20 do begin
            DIAG1_USED[I] := false;
            DIAG2_USED[I] := false;
        end;
    end;

    procedure backtrack(row, n);
    own integer row, n;
    begin
        if row > n then
            COUNT := COUNT + 1
        else
            for COL := 1 to n do begin
                if not COL_USED[COL] and not DIAG1_USED[row - COL + 10] and not DIAG2_USED[row + COL] then begin
                    COL_USED[COL] := true;
                    DIAG1_USED[row - COL + 10] := true;
                    DIAG2_USED[row + COL] := true;
                    backtrack(row + 1, n);
                    COL_USED[COL] := false;
                    DIAG1_USED[row - COL + 10] := false;
                    DIAG2_USED[row + COL] := false;
                end
            end;
    end;

    procedure count_n(n);
    own integer n;
    begin
        reset_arrays;
        COUNT := 0;
        backtrack(1, n);
        RESULT_N := COUNT;
    end;

    for N := 1 to 10 do begin
        count_n(N);
        outinteger(1, N);
        outstring(1, " ");
        outinteger(1, RESULT_N);
        outstring(1, "\n");
    end;
    stop;
end.
