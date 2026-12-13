begin
    real procedure testproc(x);
        value x;
        real x;
    begin
        testproc := x * 2;
    end;
    real r;
    r := testproc(3.5);
    outreal(1, r); outstring(1,"\n");
end
