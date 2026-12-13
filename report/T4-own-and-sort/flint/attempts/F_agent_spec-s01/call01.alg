begin
integer array a[1:20];
integer n;
integer i;
integer procedure random(r);
value r;
Boolean r;
own integer state;
begin
integer q;
if r then state := 1; else begin
q := (25173*state+13849) % 65536;
state := (25173*state+13849) - q*65536;
end;
random := state;
end;
Boolean procedure less(x, y);
value x, y;
integer x;
integer y;
less := (x < y);
Boolean procedure modless(x, y);
value x, y;
integer x;
integer y;
integer xm, ym, q;
begin
q := x % 100;
xm := x - q*100;
q := y % 100;
ym := y - q*100;
modless := (xm < ym) ∨ (xm = ym ∧ x > y);
end;
procedure sort(a, n, cmp);
integer array a;
integer n;
Boolean procedure cmp;
begin
integer i, j, t;
for i := 1 step 1 until n-1 do
for j := 1 step 1 until n-i do
if not cmp(a[j], a[j+1]) then begin
t := a[j];
a[j] := a[j+1];
a[j+1] := t;
end
end
end;
n := 20;
random(true);
a[1] := random(false);
a[2] := random(false);
a[3] := random(false);
a[4] := random(false);
a[5] := random(false);
a[6] := random(false);
a[7] := random(false);
a[8] := random(false);
a[9] := random(false);
a[10] := random(false);
a[11] := random(false);
a[12] := random(false);
a[13] := random(false);
a[14] := random(false);
a[15] := random(false);
a[16] := random(false);
a[17] := random(false);
a[18] := random(false);
a[19] := random(false);
a[20] := random(false);
sort(a, n, less);
for i := 1 step 1 until n do
outinteger(1, a[i]);
outstring(1, "\n");
sort(a, n, modless);
for i := 1 step 1 until n do
outinteger(1, a[i]);
outstring(1, "\n");
end
