begin
    integer i, j, k, n;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        integer m;
        real s;
        s := 0;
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

    outinteger(1, entier(sum(i, 1, 10, i*i) + 0.5));
    outstring(1, "\n");

    outreal(1, sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    outinteger(1, entier(sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i])) + 0.5));
    outstring(1, "\n");

    outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
