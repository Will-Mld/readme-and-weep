begin
    integer array col[1:10];
    integer n;

    integer procedure place(r); value r; integer r;
    comment counts ways to complete placement given rows 1..r-1 filled;
    begin
        integer cnt, c, i, ok;
        cnt := 0;
        if r > n then place := 1
        else
        for c := 1 step 1 until n do
        begin
            ok := 1;
            for i := 1 step 1 until r-1 do
                if col[i] = c | i - col[i] = r - c | i + col[i] = r + c
                then ok := 0;
            if ok = 1 then
            begin
                col[r] := c;
                cnt := cnt + place(r+1)
            end;
            place := cnt
        end
    end place;

    for n := 1 step 1 until 10 do
    begin
        outinteger(1, n);
        outterminator(1);
        outinteger(1, place(1));
        outstring(1, "\n")
    end
end
