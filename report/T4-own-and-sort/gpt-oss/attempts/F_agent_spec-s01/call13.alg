begin
    procedure foo(x, result); value result; integer result; integer x; begin
        result := x + 1;
    end foo;
    integer r;
    r := foo(5);
    outinteger(1, r); outstring(1, "\n");
end.
