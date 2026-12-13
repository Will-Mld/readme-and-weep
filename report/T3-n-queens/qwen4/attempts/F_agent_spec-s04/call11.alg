begin
    integer procedure f(a, b);
        integer a, b;
    begin
        f := 0;
        if a > b then
            f := 1
        else
        begin
            integer c;
            for c := 1 step 1 until b do
                f := f + (f(a + 1, b))
        end
    end f;
    outinteger(1, f(1, 4));
    outstring(1, "\n")
end
