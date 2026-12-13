begin
    integer procedure counter;
    begin
        own integer state;
        state:=state+1;
        counter:=state
    end counter;
    integer i;
    for i:=1 step 1 until 5 do
    begin
        outinteger(1, counter);
        outstring(1, "\n")
    end
end
