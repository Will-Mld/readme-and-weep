begin
    Boolean array b[1:5];
    integer i;
    for i := 1 step 1 until 5 do
        b[i] := (i > 2);
    for i := 1 step 1 until 5 do
    begin
        outinteger(1, i);
        outinteger(1, b[i]);
        outstring(1, "\n")
    end
end.
