begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer dummy;

        integer procedure B;
        begin
            integer result;
            k := k - 1;
            result := A(k, B, x1, x2, x3, x4);
            B := result;
            A := result
        end;

        if k <= 0 then
            A := x4 + x5
        else
            dummy := B
    end;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
