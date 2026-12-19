begin
    integer array v[1:20];
    integer i, first;

    integer procedure random(restart); value restart; Boolean restart;
    begin
        own integer state;
        if restart then
            state := 1
        else begin
            state := 25173 * state + 13849;
            state := state - (state % 65536) * 65536
        end;
        random := state
    end;

    procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
    begin
        integer p, q, t;
        for p := 1 step 1 until n - 1 do
            for q := 1 step 1 until n - p do
                if before(a[q+1], a[q]) then
                begin
                    t := a[q];
                    a[q] := a[q+1];
                    a[q+1] := t
                end
    end;

    integer procedure rem(x, m); value x, m; integer x, m;
        rem := x - (x % m) * m;

    Boolean procedure ascending(x, y); value x, y; integer x, y;
        ascending := x < y;

    Boolean procedure bylastdigits(x, y); value x, y; integer x, y;
        bylastdigits := rem(x, 100) < rem(y, 100)
                        | rem(x, 100) = rem(y, 100) & x > y;

    first := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, ascending);
    for i := 1 step 1 until 20 do
    begin
        outinteger(1, v[i]);
        outstring(1, "\n")
    end;

    sort(v, 20, bylastdigits);
    for i := 1 step 1 until 20 do
    begin
        outinteger(1, v[i]);
        outstring(1, "\n")
    end
end
