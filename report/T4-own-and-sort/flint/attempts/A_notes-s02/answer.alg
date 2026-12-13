array a: integer[1..20];

integer function random(restart: Boolean);
    own state: integer;
begin
    if restart then
        state := 1;
    else
        state := (25173 * state + 13849) % 65536;
    random := state;
end

boolean function lt(x: integer, y: integer);
begin
    lt := x < y;
end

boolean function mod_before(x: integer, y: integer);
begin
    mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(n: integer, before: boolean function);
    integer i, j, tmp;
begin
    for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
            if before(a[j+1], a[j]) then
                tmp := a[j];
                a[j] := a[j+1];
                a[j+1] := tmp;
        od
od

procedure main;
    integer i;
begin
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(20, lt);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
    sort(20, mod_before);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
end
