begin
    procedure foo(); begin
        own integer x;
        x := 3;
    end foo;
    foo;
    outinteger(1, 0); outstring(1, "\n");
end.
