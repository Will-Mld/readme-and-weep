begin
    integer k, answer;
    procedure A(k, x1, x2, x3, x4, x5);
        integer k, x1, x2, x3, x4, x5;
        begin
            if k <= 0 then A := x4 + x5
            else begin
                procedure B;
                begin
                    k := k - 1;
                    B := A(k, B, x1, x2, x3, x4);
                end;
                A := B;
            end
        end
    end A;
    for k := 0 step 1 until 10 do
        answer := A(k, 2, -3, 1, -1, 4);
        outinteger(1, answer)
    od
end
