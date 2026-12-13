begin
    procedure rand (restart); value r; integer r; Boolean restart; own integer state; begin
        if restart then
            state := 1
        else
            state := (25173 * state + 13849) ÷ 65536;
        r := state;
    end rand;
    integer a, b;
    a := rand(true);
    b := rand(false);
    outinteger(1, a); outstring(1, "\n");
    outinteger(1, b); outstring(1, "\n");
end.
