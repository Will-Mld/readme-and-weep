begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j, outer;

    !--- populate arrays ---------------------------------------------
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    !--- generic summation procedure ----------------------------------
    real procedure sumreal(lower, upper, f);
        value lower, upper;
        integer lower, upper;
        real procedure f;
    begin
        real sum;
        integer k;
        sum := 0.0;
        for k := lower step 1 until upper do
            sum := sum + f(k);
        sumreal := sum;
    end;

    !--- summand procedures ------------------------------------------
    real procedure sumi2proc(i);
        value i;
        integer i;
    begin
        sumi2proc := i * i;
    end;

    real procedure sum1overkproc(k);
        value k;
        integer k;
    begin
        sum1overkproc := 1 / k;
    end;

    real procedure sum1overnplus1proc(n);
        value n;
        integer n;
    begin
        sum1overnplus1proc := 1 / (n * (n + 1));
    end;

    !--- summand for the double sum ----------------------------------
    real procedure sumjofi(j);
        value j;
        integer j;
    begin
        sumjofi := a[outer, j] * b[j, outer];
    end;

    !--- results -----------------------------------------------------
    outreal(1, sumreal(1,10,sumi2proc));        outstring(1,"\n");
    outreal(1, sumreal(1,100,sum1overkproc));   outstring(1,"\n");

    begin
        real totalsum;
        totalsum := 0.0;
        for outer := 1 step 1 until 3 do
            totalsum := totalsum + sumreal(1,4,sumjofi);
        outreal(1, totalsum); outstring(1,"\n");
    end;

    outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end
