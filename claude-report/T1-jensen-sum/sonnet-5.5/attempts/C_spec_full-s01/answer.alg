begin
    integer i, j, k, n, r;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure Sum(index, lo, hi, term);
        value lo, hi;
        integer index, lo, hi;
        real term;
    begin
        real s;
        s := 0;
        for index := lo step 1 until hi do
            s := s + term;
        Sum := s
    end Sum;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    r := Sum(i, 1, 10, i * i);
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(k, 1, 100, 1 / k));
    outstring(1, "\n");

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
    outstring(1, "\n")
end
