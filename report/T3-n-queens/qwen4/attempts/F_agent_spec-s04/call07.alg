begin
    integer procedure f(a, b);
        integer a, b;
    begin
        f := 0;
        if a > b then
            f := 1
        else
            f := f(a + 1, b) + 1
    end f;
    outinteger(1, f(1, 5));
    outstring(1, "\n")
end
