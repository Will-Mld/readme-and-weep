begin
    integer function A(k, x1, x2, x3, x4, x5);
        integer k, x1, x2, x3, x4, x5;
        begin
            integer function B;
            begin
                k := k - 1;
                B := A(k, B, x1, x2, x3, x4);
            end;
            if k <= 0 then
                A := x4 + x5
            else
                A := B;
        end;

    integer k, result;
    for k := 0 step 1 until 10 do
        begin
            result := A(k, 2, -3, 1, -1, 4);
            outinteger(1, result);
            outstring(1, "\n");
        end;
end.
