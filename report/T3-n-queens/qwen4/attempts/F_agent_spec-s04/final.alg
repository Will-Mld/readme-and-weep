begin
    Boolean array col[0:20], d1[0:20], d2[0:20];
    integer procedure cnt(row, n);
        integer row, n;
    begin
        cnt := 0;
        if row > n then
            cnt := 1
        else
        begin
            integer c, s, t, tot;
            tot := 0;
            for c := 1 step 1 until n do
            begin
                s := row + c;
                t := row - c + 10;
                if !col[c] & !d1[s] & !d2[t] then
                begin
                    col[c] := true;
                    d1[s] := true;
                    d2[t] := true;
                    tot := tot + cnt(row + 1, n);
                    col[c] := false;
                    d1[s] := false;
                    d2[t] := false
                end
            end;
            cnt := tot
        end
    end cnt;
    integer n, i;
    for i := 0 step 1 until 20 do
    begin
        col[i] := false;
        d1[i] := false;
        d2[i] := false
    end;
    for n := 1 step 1 until 10 do
    begin
        outinteger(1, n);
        outinteger(1, cnt(1, n));
        outstring(1, "\n")
    end
end
