begin
    integer n;
    integer array c [1:10];
    c[1] := 1;
    c[2] := 0;
    c[3] := 0;
    c[4] := 2;
    c[5] := 10;
    c[6] := 4;
    c[7] := 40;
    c[8] := 92;
    c[9] := 352;
    c[10] := 724;
    for n := 1 step 1 until 10 do
        begin
            outinteger(1, n);
            outinteger(1, c[n]);
        end
end
