integer array a[1:3,1:4], b[1:4,1:3];
integer outer_i;
real inner_res;
real res1, res2, res3, res4;
integer i, j;

procedure sum(lower, upper, result, f);
    integer lower, upper;
    real result;
    procedure f(i, v);
    integer i;
    real v;
    real temp;
    integer k;
begin
    result := 0.0;
    temp := 0.0;
    for k := lower step 1 until upper do
        begin
            f(k, temp);
            result := result + temp;
        end
end;

procedure sumi(i, v);
    integer i;
    real v;
begin
    v := i * i;
end;

procedure sumrec(k, v);
    integer k;
    real v;
begin
    v := 1.0 / k;
end;

procedure term(n, v);
    integer n;
    real v;
begin
    v := 1.0 / (n * (n + 1));
end;

procedure inner_sum(j, v);
    integer j;
    real v;
begin
    v := a[outer_i, j] * b[j, outer_i];
end;

procedure outer_summand(i, v);
    integer i;
    real v;
begin
    outer_i := i;
    sum(1, 4, inner_res, inner_sum);
    v := inner_res;
end;

begin
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            begin
                a[i, j] := i + j;
                b[j, i] := j - i;
            end;

    sum(1, 10, res1, sumi);
    sum(1, 100, res2, sumrec);
    sum(1, 3, res3, outer_summand);
    sum(1, 50, res4, term);

    outinteger(1, entier(res1));
    outstring(1, "\n");
    outreal(1, res2);
    outstring(1, "\n");
    outinteger(1, entier(res3));
    outstring(1, "\n");
    outreal(1, res4);
    outstring(1, "\n");
end.
