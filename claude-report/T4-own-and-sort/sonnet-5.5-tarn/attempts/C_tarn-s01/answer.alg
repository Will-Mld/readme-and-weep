begin
    integer array v[1:20];
    integer i, dummy;

    integer procedure random(restart);
        value restart;
        Boolean restart;
    begin
        own integer state;
        integer t;
        if restart then
            state := 1
        else
        begin
            t := 25173 * state + 13849;
            state := t - (t % 65536) * 65536
        end;
        random := state
    end;

    procedure sort(a, n, before);
        value n;
        integer array a;
        integer n;
        Boolean procedure before;
    begin
        integer p, q, w;
        for p := 1 step 1 until n - 1 do
            for q := 1 step 1 until n - p do
                if before(a[q+1], a[q]) then
                begin
                    w := a[q];
                    a[q] := a[q+1];
                    a[q+1] := w
                end
    end;

    Boolean procedure ascending(x, y);
        value x, y;
        integer x, y;
        ascending := x < y;

    Boolean procedure bylasttwo(x, y);
        value x, y;
        integer x, y;
    begin
        integer r, s;
        r := x - (x % 100) * 100;
        s := y - (y % 100) * 100;
        bylasttwo := r < s | (r = s & x > y)
    end;

    procedure printall;
    begin
        integer k;
        for k := 1 step 1 until 20 do
        begin
            outinteger(1, v[k]);
            outstring(1, "\n")
        end
    end;

    dummy := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, ascending);
    printall;

    sort(v, 20, bylasttwo);
    printall
end
