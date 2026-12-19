begin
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
    end random;

    procedure sort(a, n, before);
        value n;
        integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        again:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto again
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y;
        integer x, y;
    begin
        less := x < y
    end less;

    Boolean procedure modless(x, y);
        value x, y;
        integer x, y;
    begin
        integer mx, my;
        mx := x - (x % 100) * 100;
        my := y - (y % 100) * 100;
        modless := mx < my | (mx = my & x > y)
    end modless;

    procedure print(a, n);
        value n;
        integer n;
        integer array a;
    begin
        integer i;
        for i := 1 step 1 until n do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end
    end print;

    integer array v[1:20];
    integer k, dummy;

    dummy := random(true);
    for k := 1 step 1 until 20 do
        v[k] := random(false);

    sort(v, 20, less);
    print(v, 20);
    sort(v, 20, modless);
    print(v, 20)
end
