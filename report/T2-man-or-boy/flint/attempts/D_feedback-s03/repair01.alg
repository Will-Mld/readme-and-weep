begin
    integer answer;
    procedure A(k, x1, x2, x3, x4, x5) value k; integer k;
    begin
        procedure B;
        begin
            k := k - 1;
            A(k, B, x1, x2, x3, x4);
        end B;
        if k <= 0 then answer := x4 + x5
        else B;
    end A;
    for k := 0 step 1 until 10 do
        A(k, 2, -3, 1, -1, 4);
        outinteger(1, answer)
    od
end
