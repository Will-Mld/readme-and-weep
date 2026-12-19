begin
    integer n, count, i;
    integer array col[1:10], up[2:20], down[-9:9];

    procedure place(r); value r; integer r;
    begin
        integer c;
        for c := 1 step 1 until n do
            if col[c] = 0 & up[r+c] = 0 & down[r-c] = 0 then
            begin
                col[c] := up[r+c] := down[r-c] := 1;
                if r = n then count := count + 1
                else place(r+1);
                col[c] := up[r+c] := down[r-c] := 0
            end
    end;

    for i := 1 step 1 until 10 do col[i] := 0;
    for i := 2 step 1 until 20 do up[i] := 0;
    for i := -9 step 1 until 9 do down[i] := 0;

    for n := 1 step 1 until 10 do
    begin
        count := 0;
        place(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n")
    end
end
