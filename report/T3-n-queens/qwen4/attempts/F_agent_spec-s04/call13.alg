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
    integer i;
    for i := 1 step 1 until 3 do
        outinteger(1, f(i, 5))
end
