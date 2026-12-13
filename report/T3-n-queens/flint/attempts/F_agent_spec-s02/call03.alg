begin
    integer n, cnt;
    integer array col [1:20];
    integer array diag1 [1:20];
    integer array diag2 [1:20];
    integer i;
    procedure place(r);
        value r;
        integer r;
        begin
            integer c;
            if r > n then
                cnt := cnt + 1;
            else
                for c := 1 step 1 until n do
                    if col[c]=0 and diag1[r-c+n]=0 and diag2[r+c]=0 then
                        col[c] := 1;
                        diag1[r-c+n] := 1;
                        diag2[r+c] := 1;
                        place(r+1);
                        col[c] := 0;
                        diag1[r-c+n] := 0;
                        diag2[r+c] := 0;
                    end;
                end;
            end;
        end;
    end place;
    for n := 1 step 1 until 10 do
        cnt := 0;
        for i := 1 step 1 until 20 do
            col[i] := 0;
            diag1[i] := 0;
            diag2[i] := 0;
        end;
        place(1);
        outinteger(1, n);
        outinteger(1, cnt);
    end;
end
