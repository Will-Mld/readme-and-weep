begin
    real procedure test(x);
        value x;
        integer x;
    begin
        test := x + 1;
    end;
    real r;
    r := test(3);
    outreal(1, r); outstring(1,"\n");
end
