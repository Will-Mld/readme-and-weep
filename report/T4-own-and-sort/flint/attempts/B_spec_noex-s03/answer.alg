begin
  integer array a[1:20];
  integer n, i;

  n := 20;

  integer procedure random(restart) ;
    own integer state;
    if restart then state := 1; else state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) ÷ 65536);
    random := state;

  boolean procedure lt(x, y) ;
    lt := x < y;

  boolean procedure modlt(x, y) ;
    integer xm, ym;
    xm := x - 100 * (x ÷ 100);
    ym := y - 100 * (y ÷ 100);
    modlt := (xm < ym) ∨ (xm = ym ∧ x > y);

  procedure sort(a, n, before) ;
    array a;
    integer n;
    procedure before;
    integer i, j, t;
    for i := 1, n-1, 1 do
      for j := 1, n-i, 1 do
        if not before(a[j], a[j+1]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;

  i := random(true);
  for i := 1, n do
    a[i] := random(false);

  sort(a, n, lt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");

  sort(a, n, modlt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");
end
