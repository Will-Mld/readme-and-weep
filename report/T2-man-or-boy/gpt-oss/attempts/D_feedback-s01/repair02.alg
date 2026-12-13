integer procedure A(k, f1, x2, x3, x4, x5);
integer k, x2, x3, x4, x5;
integer procedure f1;
begin
    integer procedure B;
    begin
        k := k - 1;
        B := A(k, B, f1, x2, x3, x4);
        A := B
    end;
    if k <= 0 then
        A := x4 + x5
    else
        B
end;

integer procedure P;
begin
    P := 2
end;

begin
    integer i;
    for i := 0 step 1 until 10 do
        begin
            outinteger(1, A(i, P, -3, 1, -1, 4));
            outstring(1, "\n")
        end
end.
