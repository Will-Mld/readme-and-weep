begin
    integer i, j, k, n, result;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        integer m;
        real s;
        s := 0.0;
        for m := lower step 1 until upper do
        begin
            index := m;
            s := s + term
        end;
        sum := s
    end;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    result := sum(i, 1, 10, i*i);
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    result := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
