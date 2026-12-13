begin
    integer procedure f(a, b);
        integer a, b;
    begin
        f := 0;
        if a > b then
            f := 1
        else
            f := 1 + f(a + 1, b)
    end f;
    outinteger(1, f(1, 4));
    outstring(1, "\n")
end
