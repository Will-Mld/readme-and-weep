begin
integer array a[1:20];
integer n, i, r;
integer procedure random(restart);
value restart;
Boolean restart;
begin
own integer state;
integer t, q;
if restart then state := 1 else begin
t := 25173*state+13849;
q := t % 65536;
state := t - q*65536
end;
random := state
end
Boolean procedure less(x, y);
value x, y;
integer x; integer y;
less := (x < y)
Boolean procedure modless(x, y);
value x, y;
integer x; integer y;
begin
integer q, r, s;
q := x % 100;
r := x - q*100;
q := y % 100;
s := y - q*100;
modless := (r < s) | (r = s & x > y)
end
procedure sort(a, n, before);
array a; integer n; procedure before;
begin
integer i, j, t;
for i := 1 step 1 until n-1 do
for j := 1 step 1 until n-i do
if !before(a[j], a[j+1]) then begin
t := a[j];
a[j] := a[j+1];
a[j+1] := t
end
end
end
r := random(true);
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
sort(a, 20, less);
for i := 1 step 1 until 20 do
outinteger(1, a[i]);
outstring(1, "\n");
sort(a, 20, modless);
for i := 1 step 1 until 20 do
outinteger(1, a[i]);
outstring(1, "\n");
end
