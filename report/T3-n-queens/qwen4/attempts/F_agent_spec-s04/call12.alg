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
            c := 0;
        L: c := c + 1;
            f := f + f(a + 1, b);
            if c < b then go to L
        end
    end f;
    outinteger(1, f(1, 4));
    outstring(1, "\n")
end
