begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer cur_i;
    real sum1, sum2, sum3, sum4;

    real procedure sumproc(lower, upper, summand);
    integer lower, upper; value lower, upper;
    real procedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    real procedure sum_i2(i);
    integer i; value i;
    begin
        sum_i2 := i * i;
    end;

    real procedure sum_1_over_k(k);
    integer k; value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    real procedure inner_summand(j);
    integer j; value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    real procedure outer_summand(i);
    integer i; value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    real procedure sum_1_over_nplus1(n);
    integer n; value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
