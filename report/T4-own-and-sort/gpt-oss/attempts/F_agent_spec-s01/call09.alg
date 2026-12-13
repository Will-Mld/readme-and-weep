begin
    procedure foo; begin
        own integer x;
        x := 3;
    end foo;
    foo;
    outstring(1, "\n");
end.
