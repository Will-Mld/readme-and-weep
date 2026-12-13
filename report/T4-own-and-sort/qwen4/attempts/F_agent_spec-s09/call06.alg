begin
    integer procedure random(restart); Boolean restart;
    begin
        own integer state;
        if restart then
            state:=1;
        if ¬restart then
            state := (25173*state + 13849) % 65536;
        random:=state
    end random;
    outinteger(1, random(true));
    outinteger(1, random(false));
    outinteger(1, random(false));
    outinteger(1, (25173*1+13849) % 65536)
end
