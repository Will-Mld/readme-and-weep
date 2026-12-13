begin
    integer procedure fact(n);
        integer n;
    begin
        if n <= 1 then
            fact := 1
        else
            fact := n * fact(n - 1)
    end fact;
    outinteger(1, fact(5));
    outstring(1, "\n")
end
