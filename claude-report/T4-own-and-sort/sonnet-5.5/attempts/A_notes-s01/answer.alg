begin
    integer array v[1:20];
    integer i, dummy;

    integer procedure random(restart);
        value restart; Boolean restart;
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
    end random;

    procedure sort(a, n, before);
        value n; integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        shift:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto shift
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y; integer x, y;
    less := x < y;

    Boolean procedure bymod(x, y);
        value x, y; integer x, y;
    begin
        integer p, q;
        p := x - (x % 100) * 100;
        q := y - (y % 100) * 100;
        bymod := p < q | (p = q & x > y)
    end bymod;

    procedure print;
    begin
        integer k;
        for k := 1 step 1 until 20 do
        begin
            outinteger(1, v[k]);
            outstring(1, "\n")
        end
    end print;

    dummy := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, less);
    print;
    sort(v, 20, bymod);
    print
end
