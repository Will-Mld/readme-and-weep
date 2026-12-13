begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j, index, outerIndex;

    real procedure sumreal(lower, upper, f);
        value lower, upper;
        integer lower, upper;
        procedure f;
    begin
        real sum;
        integer k;
        sum := 0.0;
        for k := lower step 1 until upper do
            begin
                index := k;
                sum := sum + f();
            end;
        sumreal := sum;
    end;

    real procedure sumi2proc;
    begin
        sumi2proc := index * index;
    end;

    real procedure sum1overkproc;
    begin
        sum1overkproc := 1 / index;
    end;

    real procedure sum1overnplus1proc;
    begin
        sum1overnplus1proc := 1 / (index * (index + 1));
    end;

    real procedure sumjofi;
    begin
        sumjofi := a[outerIndex, index] * b[index, outerIndex];
    end;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    outreal(1, sumreal(1,10,sumi2proc)); outstring(1,"\n");
    outreal(1, sumreal(1,100,sum1overkproc)); outstring(1,"\n");

    begin
        real totalsum;
        totalsum := 0.0;
        for outerIndex := 1 step 1 until 3 do
            totalsum := totalsum + sumreal(1,4,sumjofi);
        outreal(1, totalsum); outstring(1,"\n");
    end;

    outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end
