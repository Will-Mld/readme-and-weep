integer procedure ConstMinus3;
begin
    ConstMinus3 := -3
end;

integer procedure A(k, x1, x2, x3, x4, x5);
integer k, x1, x3, x4, x5;
integer procedure x2;
begin
    integer procedure B;
    begin
        k := k - 1;
        B := A(k, B, x1, x2, x3, x4);
        A := B
    end;
    if k <= 0 then
        A := x4 + x5
    else
        B
end;

begin
    integer i;
    for i := 0 step 1 until 10 do
        begin
            outinteger(1, A(i, 2, ConstMinus3, 1, -1, 4));
            outstring(1, "\n")
        end
end.
