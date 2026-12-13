begin
    integer procedure random(restart); Boolean restart;
    begin
        own integer state;
        if restart then
            begin state:=1; random:=1 end
        else
            begin
                state := (25173*state + 13849) % 65536;
                random := state
            end
    end random;
    integer i, x;
    random(true);
    outinteger(1, random(false));
    outinteger(1, random(false));
    outinteger(1, random(false));
    outstring(1, "\n");
    x:=random(false);
    outinteger(1, x)
end
