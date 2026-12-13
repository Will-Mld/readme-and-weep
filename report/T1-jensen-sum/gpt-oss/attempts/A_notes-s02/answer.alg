begin
    integer i, j;
    real res, totalRes;
    own integer a[1:3,1:4];
    own integer b[1:4,1:3];

    procedure sum(fun, lower, upper, result);
        procedure fun(integer); real;
        integer lower, upper;
        real result;
        integer i;
    begin
        result := 0.0;
        for i := lower to upper do
            result := result + fun(i)
        end for
    end sum;

    procedure sq(integer i); real;
    begin
        sq := i*i
    end sq;

    procedure inv(integer k); real;
    begin
        inv := 1.0 / k
    end inv;

    procedure innerSum(j, res);
        integer j;
        real res;
        procedure temp(integer i); real;
        begin
            temp := a[i,j] * b[j,i]
        end temp;
    begin
        sum(temp, 1, 3, res)
    end innerSum;

    procedure jProc(integer j); real;
        real innerVal;
    begin
        innerSum(j, innerVal);
        jProc := innerVal
    end jProc;

    procedure outerSum(res);
        real res;
    begin
        sum(jProc, 1, 4, res)
    end outerSum;

    procedure f(integer n); real;
    begin
        f := 1.0 / (n * (n+1))
    end f;

    for i := 1 to 3 do
        for j := 1 to 4 do
            a[i,j] := i + j
        end for
    end for;

    for j := 1 to 4 do
        for i := 1 to 3 do
            b[j,i] := j - i
        end for
    end for;

    sum(sq, 1, 10, res);
    outinteger(1, entier(res));
    outstring(1, "\n");

    sum(inv, 1, 100, res);
    outreal(1, res);
    outstring(1, "\n");

    outerSum(totalRes);
    outinteger(1, entier(totalRes));
    outstring(1, "\n");

    sum(f, 1, 50, res);
    outreal(1, res);
    outstring(1, "\n");

    stop
end.
