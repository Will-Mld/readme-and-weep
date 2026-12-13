begin
    Boolean array col[1:10];
    integer procedure f(a, b);
        integer a, b;
    begin
        f := 0;
        if a > b then
            f := 1
        else
        begin
            integer c, r;
            for c := 1 step 1 until b do
            begin
                if !col[c] then
                begin
                    col[c] := true;
                    r := f(a + 1, b);
                    col[c] := false;
                    f := f + r
                end
            end
        end
    end f;
    integer i;
    for i := 1 step 1 until 10 do
        col[i] := false;
    outinteger(1, f(1, 4));
    outstring(1, "\n")
end
