begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer t;

        integer procedure B;
        begin
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        end;

        if k <= 0 then
            begin
                t := x4;
                A := t + x5
            end
        else
            t := B
    end;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
