begin
    integer n, total, i;
    integer array rw[0:10], d1[0:20], d2[0:20];

    integer procedure back(cc, nn);
        value cc, nn; integer cc, nn;
        begin
            integer r, tot;
            tot := 0;
            for r := 1 step 1 until nn do
                if rw[r] = 0 & d1[cc+r] = 0 & d2[r-cc+nn] = 0 then
                begin
                    rw[r] := 1; d1[cc+r] := 1; d2[r-cc+nn] := 1;
                    if cc = nn then tot := tot + 1
                               else tot := tot + back(cc+1, nn);
                    rw[r] := 0; d1[cc+r] := 0; d2[r-cc+nn] := 0
                end;
            back := tot
        end;

    for n := 1 step 1 until 10 do
    begin
        for i := 0 step 1 until 10 do rw[i] := 0;
        for i := 0 step 1 until 20 do d1[i] := 0;
        for i := 0 step 1 until 20 do d2[i] := 0;
        total := back(1, n);
        outinteger(1, n); outinteger(1, total); outstring(1, "\n")
    end
end
