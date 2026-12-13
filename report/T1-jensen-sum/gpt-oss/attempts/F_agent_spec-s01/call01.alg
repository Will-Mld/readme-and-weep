begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];

    integer i, j;
    ! Fill arrays
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    ! Define summation procedure
    real procedure sum_real(lower, upper, f);
        value lower, upper;
        real procedure f;
        real sum;
        integer k;
    begin
        sum := 0.0;
        for k := lower step 1 until upper do
            sum := sum + f(k);
        sum_real := sum;
    end

    ! Define summand procedures
    real procedure sum_i2_proc(i);
        value i;
        real sum_i2_proc;
    begin
        sum_i2_proc := i * i;
    end

    real procedure sum_1_over_k_proc(k);
        value k;
        real sum_1_over_k_proc;
    begin
        sum_1_over_k_proc := 1 / k;
    end

    real procedure sum_1_over_n_plus1_proc(n);
        value n;
        real sum_1_over_n_plus1_proc;
    begin
        sum_1_over_n_plus1_proc := 1 / (n * (n + 1));
    end

    ! Compute sum i*i 1..10
    outreal(1, sum_real(1,10,sum_i2_proc)); outstring(1,"\n");

    ! Compute sum 1/k 1..100
    outreal(1, sum_real(1,100,sum_1_over_k_proc)); outstring(1,"\n");

    ! Compute double sum nested
    begin
        integer i;
        real total_sum;
        ! define sum_j_of_i procedure
        real procedure sum_j_of_i(j);
            value j;
            real sum_j_of_i;
        begin
            sum_j_of_i := a[i,j] * b[j,i];
        end
        total_sum := 0.0;
        for i := 1 step 1 until 3 do
            total_sum := total_sum + sum_real(1,4,sum_j_of_i);
        outreal(1, total_sum); outstring(1,"\n");
    end

    ! Compute sum 1/(n*(n+1)) 1..50
    outreal(1, sum_real(1,50,sum_1_over_n_plus1_proc)); outstring(1,"\n");
end
