begin
    integer x;
    procedure bar(y); value y; integer y; begin
        x := y;
    end bar;
    x := 5;
    bar(10);
    outinteger(1, x);
    outstring(1, "\n");
end.
