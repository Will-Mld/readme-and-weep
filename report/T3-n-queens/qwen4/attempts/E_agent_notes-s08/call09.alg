begin
    boolean array uc[1:10], ud1[1:20], ud2[1:20];
    integer total, n, i;

    procedure place(y, m);
        integer y, m;
        begin
            integer j;
            if y > m then
                total := total + 1
            else
                for j := 1 step 1 until m do
                    if !uc[j] & !ud1[y+j] & !ud2[y-j+m] then
                        begin
                            uc[j] := ud1[y+j] := ud2[y-j+m] := true;
                            place(y+1, m);
                            uc[j] := ud1[y+j] := ud2[y-j+m] := false
                        end
        end;

    for n := 1 step 1 until 10 do
        begin
            for i := 1 step 1 until 10 do
                uc[i] := ud1[i] := ud2[i] := false;
            total := 0;
            place(1, n);
            outinteger(1, n);
            outinteger(1, total);
            outstring(1, "\n")
        end
end
