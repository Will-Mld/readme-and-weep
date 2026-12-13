begin
    own integer MAXN;
    own Boolean col_used[1..10];
    own Boolean diag1_used[1..20];
    own Boolean diag2_used[1..20];
    own integer count;
    own integer result_n;
    own integer i, j, n, col;

    MAXN := 10;

    procedure reset_arrays;
    begin
        for i := 1 to MAXN do col_used[i] := false;
        for i := 1 to 2*MAXN do begin
            diag1_used[i] := false;
            diag2_used[i] := false;
        end;
    end;

    procedure backtrack(row, n);
    begin
        if row > n then
            count := count + 1
        else
            for col := 1 to n do begin
                if not col_used[col] and not diag1_used[row - col + MAXN] and not diag2_used[row + col] then begin
                    col_used[col] := true;
                    diag1_used[row - col + MAXN] := true;
                    diag2_used[row + col] := true;
                    backtrack(row + 1, n);
                    col_used[col] := false;
                    diag1_used[row - col + MAXN] := false;
                    diag2_used[row + col] := false;
                end
            end;
    end;

    procedure count_n(n);
    begin
        reset_arrays;
        count := 0;
        backtrack(1, n);
        result_n := count;
    end;

    for n := 1 to 10 do begin
        count_n(n);
        outinteger(1, n);
        outstring(1, " ");
        outinteger(1, result_n);
        outstring(1, "\n");
    end;
    stop;
end.
