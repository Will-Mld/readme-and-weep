begin
    procedure random(restart); value result; integer result; Boolean restart; own integer state; begin
        if restart then
            state := 1
        else
            state := (25173 * state + 13849) ÷ 65536;
        result := state;
    end random;
    integer r;
    r := random(true);
    outinteger(1, r); outstring(1, "\n");
    r := random(false);
    outinteger(1, r); outstring(1, "\n");
end.
